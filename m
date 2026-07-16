From: "Lunkentuss" <Lunkentuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kftray: init at 0.27.30
Date: Thu, 16 Jul 2026 00:37:27 +0000
Message-ID: <450805.rc3591729024@nixpkgs.nixlore.dev>
In-Reply-To: <450805.rc3552252222@nixpkgs.nixlore.dev>
References: <450805@nixpkgs.nixlore.dev> <450805.rc3552252222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450805#discussion_r3591729024
X-GitHub-Login: Lunkentuss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kf/kftray/package.nix b/pkgs/by-name/kf/kftray/package.nix
> @@ -0,0 +1,146 @@
> [...]
> +    doCheck = false;
> +
> +    meta = {
> +      description = "Kubectl port-forward manager";
> +      homepage = "https://github.com/hcavarsan/kftray";
> +      license = with lib.licenses; [ gpl3 ];
> +      maintainers = [
> +        # lunkentuss

Done in 5dd3a8c6c85e0113627bf9a78b4b9cc11cdcd469.
