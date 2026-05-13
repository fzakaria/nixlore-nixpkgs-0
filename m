From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: replace `replace` with `sed`
Date: Wed, 13 May 2026 18:57:41 +0000
Message-ID: <519764.c4444321705@nixpkgs.nixlore.dev>
In-Reply-To: <519764@nixpkgs.nixlore.dev>
References: <519764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519764#issuecomment-4444321705
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is definitely recommended to use `substituteInPlace` and `--replace-fail` rather than sed
