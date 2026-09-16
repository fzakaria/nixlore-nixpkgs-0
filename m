From: "stefanboca" <stefanboca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pprof: 0-unstable-2026-03-02 -> 0-unstable-2026-09-03
Date: Wed, 16 Sep 2026 04:38:59 +0000
Message-ID: <559856.rc4022542658@nixpkgs.nixlore.dev>
In-Reply-To: <559856.patch.013f5f07cac6@nixpkgs.nixlore.dev>
References: <559856@nixpkgs.nixlore.dev> <559856.patch.013f5f07cac6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559856#discussion_r4022542658
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pp/pprof/package.nix b/pkgs/by-name/pp/pprof/package.nix
> @@ -51,6 +51,9 @@ buildGoModule {
>        This is not an official Google product.
>      '';
>      mainProgram = "pprof";
> -    maintainers = with lib.maintainers; [ hzeller ];
> +    maintainers = with lib.maintainers; [
> +      hzeller
> +      lromor

@lromor, are you aware of this and in agreement?
