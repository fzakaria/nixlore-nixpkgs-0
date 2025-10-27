From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onscripter-en: reinit at 2025-06-08
Date: Mon, 27 Oct 2025 16:43:31 +0000
Message-ID: <456025.rc2466360520@nixpkgs.nixlore.dev>
In-Reply-To: <456025.patch.bcd459b09a0b@nixpkgs.nixlore.dev>
References: <456025@nixpkgs.nixlore.dev> <456025.patch.bcd459b09a0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456025#discussion_r2466360520
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onscripter-en/package.nix b/pkgs/by-name/on/onscripter-en/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://github.com/Galladite27/ONScripter-EN";
> +    description = "Visual novel scripting engine, with support for English and Japanese.";
> +    license = lib.licenses.gpl2;
> +    mainProgram = "onscripter-en";
> +    maintainers = with lib.maintainers; [
> +      Freikugel

(another reason why maintainer entry addition must be in the same PR: this evaluation fails (see the checks))
