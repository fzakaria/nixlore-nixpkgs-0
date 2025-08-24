From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmgui: init at 1.0.0
Date: Sun, 24 Aug 2025 19:55:20 +0000
Message-ID: <436160.rc2296786667@nixpkgs.nixlore.dev>
In-Reply-To: <436160.patch.b65a6037444f@nixpkgs.nixlore.dev>
References: <436160@nixpkgs.nixlore.dev> <436160.patch.b65a6037444f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436160#discussion_r2296786667
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmgui/package.nix b/pkgs/by-name/nm/nmgui/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +  meta = {
> +    description = "Python library for interacting with NetworkManager CLI";
> +    homepage = "https://github.com/s-adi-dev/nmgui";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ktechmidas ];
> +    mainProgram = "nmgui";
> +    platforms = inherit (networkmanager.meta) platforms;

Not how inherit works:
```suggestion
    inherit (networkmanager.meta) platforms;
```
