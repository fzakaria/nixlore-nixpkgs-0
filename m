From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mignon-icon-theme: init at 2025-09-22
Date: Sat, 13 Sep 2025 07:02:49 +0000
Message-ID: <442500.rc2345972285@nixpkgs.nixlore.dev>
In-Reply-To: <442500.patch.ebce2492bde7@nixpkgs.nixlore.dev>
References: <442500@nixpkgs.nixlore.dev> <442500.patch.ebce2492bde7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442500#discussion_r2345972285
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mignon-icon-theme/package.nix b/pkgs/by-name/mi/mignon-icon-theme/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Flat, Pastel, Cute Icons for Linux";
> +    homepage = "https://github.com/IgorFerreiraMoraes/Mignon-icon-theme";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ Silk-OT ];
> +    mainProgram = "mignon-icon-theme";

continuing the convo from the previous PR, there's no executables in this package, so `meta.mainProgram` is of no use
```suggestion
```
