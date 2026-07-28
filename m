From: "sshine" <sshine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hk: add git to nativeCheckInputs, add sshine to maintainers
Date: Tue, 28 Jul 2026 13:26:46 +0000
Message-ID: <546621.rc3665874624@nixpkgs.nixlore.dev>
In-Reply-To: <546621.rc3665857194@nixpkgs.nixlore.dev>
References: <546621@nixpkgs.nixlore.dev> <546621.rc3665857194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546621#discussion_r3665874624
X-GitHub-Login: sshine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hk/hk/package.nix b/pkgs/by-name/hk/hk/package.nix
> @@ -10,6 +10,7 @@
>    libgit2,
>    openssl,
>    usage,
> +  git,

CI delivers an answer:
```
Error: Commit 6f5841812b02fa9de2433f7122eabfa805e8ad19's message's subject ("Update pkgs/by-name/hk/hk/package.nix") was detected as not meeting our guidelines because it does not contain a colon followed by a whitespace. There are likely other issues as well.
Commit b67f5077d2bc3a8f353511f4ec7fbe1227e601e7's message's subject ("hk: add git to nativeCheckInputs, add sshine to maintainers") passed our automated checks!
Error: Please review the guidelines at <https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions>, as well as the applicable area-specific guidelines linked there.
Error: Committers: merging is discouraged.
```
