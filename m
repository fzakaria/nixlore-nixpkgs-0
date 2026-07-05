From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: largely remove danth from maintainers
Date: Sun, 05 Jul 2026 13:28:52 +0000
Message-ID: <538448.rc3524975591@nixpkgs.nixlore.dev>
In-Reply-To: <538448.patch.3bc78b00e83b@nixpkgs.nixlore.dev>
References: <538448@nixpkgs.nixlore.dev> <538448.patch.3bc78b00e83b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538448#discussion_r3524975591
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/ascii-image-converter/package.nix b/pkgs/by-name/as/ascii-image-converter/package.nix
> @@ -21,7 +21,7 @@ buildGoModule (finalAttrs: {
>      description = "Convert images into ASCII art on the console";
>      homepage = "https://github.com/TheZoraiz/ascii-image-converter#readme";
>      license = lib.licenses.asl20;
> -    maintainers = with lib.maintainers; [ danth ];
> +    maintainers = [ ];

Never used this software but I may consider adopting it since development seems paused and it's just a simple go package. If you don't know anyone else more suited feel free to add me.
