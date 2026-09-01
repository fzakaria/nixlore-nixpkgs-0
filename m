From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stackit-cli: 0.71.0 -> 0.72.0
Date: Tue, 01 Sep 2026 20:50:41 +0000
Message-ID: <558255.rc3908321386@nixpkgs.nixlore.dev>
In-Reply-To: <558255.rc3897353902@nixpkgs.nixlore.dev>
References: <558255@nixpkgs.nixlore.dev> <558255.rc3897353902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558255#discussion_r3908321386
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stackit-cli/package.nix b/pkgs/by-name/st/stackit-cli/package.nix

You mean the removal of `-w`?

```
-s
	Omit the symbol table and debug information.
	Implies the -w flag, which can be negated with -w=0.
```
