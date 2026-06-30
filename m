From: "sorooris" <sorooris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyper8 init at 1.0.1
Date: Tue, 30 Jun 2026 18:45:45 +0000
Message-ID: <537137.rc3501099446@nixpkgs.nixlore.dev>
In-Reply-To: <537137.rc3501075612@nixpkgs.nixlore.dev>
References: <537137@nixpkgs.nixlore.dev> <537137.rc3501075612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537137#discussion_r3501099446
X-GitHub-Login: sorooris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyper8/package.nix b/pkgs/by-name/hy/hyper8/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  cargoDeps = pkgs.rustPlatform.fetchCargoVendor {
> +    inherit src;
> +    hash = "sha256-AQAWGmzixDFfL7wqJJXCvNSYojVtYHRP0zqdj0C8JRE=";
> +  };
> +
> +  meta = {
> +    homepage = "https://hyper8.org";
> +    description = "A static site generator for video publishing.";

@FliegendeWurst  oh no, i just noticed your feedback and ruined the chance to apply your suggestions, i'll fix them all, many thanks for taking time, sorry i'm a bit stressed out by this
