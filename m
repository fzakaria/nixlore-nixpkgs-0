From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charon: init at 2026.08.15
Date: Sat, 05 Dec 2026 18:24:25 +0000
Message-ID: <598053.rc4812638140@nixpkgs.nixlore.dev>
In-Reply-To: <598053.patch.63bb766bbcd9@nixpkgs.nixlore.dev>
References: <598053@nixpkgs.nixlore.dev> <598053.patch.63bb766bbcd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598053#discussion_r4812638140
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/charon/package.nix b/pkgs/by-name/ch/charon/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  meta = {
> +    description = "Analyze Rust crates without touching compiler internals";
> +    homepage = "https://github.com/AeneasVerif/charon";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [
> +      GaetanLepage
> +      evanwporter

@GaetanLepage are you okay with being maintainer of the rust package?
