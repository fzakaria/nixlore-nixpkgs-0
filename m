From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seamonkey: init at 2.53.23
Date: Wed, 01 Jul 2026 12:49:43 +0000
Message-ID: <510712.rc3506008793@nixpkgs.nixlore.dev>
In-Reply-To: <510712.patch.a3ae4b6100ad@nixpkgs.nixlore.dev>
References: <510712@nixpkgs.nixlore.dev> <510712.patch.a3ae4b6100ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510712#discussion_r3506008793
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seamonkey/package.nix b/pkgs/by-name/se/seamonkey/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libpulseaudio libGL ]}"
> +  '';
> +
> +  meta = with lib; {
> +    description = "The SeaMonkey project is a community effort to deliver production-quality releases of code names previously known as 'Mozilla Application Suite'";
> +    homepage = "https://www.seamonkey-project.org/";
> +    license = licenses.mpl20;
> +    platforms = [ "x86_64-linux" ];

```suggestion
    platforms = [ "x86_64-linux" ];
    maintainers = [ lib.maintainers.redhood ];
```
