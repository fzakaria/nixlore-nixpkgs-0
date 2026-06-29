From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildFishPlugin: allow `finalAttrs` pattern
Date: Mon, 29 Jun 2026 14:37:02 +0000
Message-ID: <536604.rc3492496867@nixpkgs.nixlore.dev>
In-Reply-To: <536604.patch.f9ca6dfff1da@nixpkgs.nixlore.dev>
References: <536604@nixpkgs.nixlore.dev> <536604.patch.f9ca6dfff1da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536604#discussion_r3492496867
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/build-fish-plugin.nix b/pkgs/shells/fish/plugins/build-fish-plugin.nix
> @@ -3,84 +3,69 @@
>    lib,
>    writeScript,
>    wrapFish,
> +  writableTmpDirAsHomeHook,

Nit: switching to this hook is unrelated to `finalAttrs` and should have been in a separate commit, to ease reverting should the need arise.
