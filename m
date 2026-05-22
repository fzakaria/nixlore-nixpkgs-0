From: "bk-debug" <bk-debug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: fix broken nix syntax
Date: Fri, 22 May 2026 14:11:24 +0000
Message-ID: <523048.c4519460149@nixpkgs.nixlore.dev>
In-Reply-To: <523048@nixpkgs.nixlore.dev>
References: <523048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523048#issuecomment-4519460149
X-GitHub-Login: bk-debug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem was that applyPatches expected a set but found a function
