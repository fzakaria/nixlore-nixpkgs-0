From: "outten45" <outten45@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcamera: fix regression due to library paths change
Date: Wed, 23 Jul 2025 21:30:50 +0000
Message-ID: <427606.c3110227736@nixpkgs.nixlore.dev>
In-Reply-To: <427606@nixpkgs.nixlore.dev>
References: <427606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427606#issuecomment-3110227736
X-GitHub-Login: outten45
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worked for me too. I created a module and overrideAttrs to limit compiling all dependencies (probably doing something wrong).

https://gist.github.com/outten45/94361183164ab5e7790253c685176e57
