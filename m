From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chuffed: init at 0.13.2
Date: Fri, 21 Nov 2025 12:18:41 +0000
Message-ID: <463547.rc2549583351@nixpkgs.nixlore.dev>
In-Reply-To: <463547.patch.2a4cf2bdd13c@nixpkgs.nixlore.dev>
References: <463547@nixpkgs.nixlore.dev> <463547.patch.2a4cf2bdd13c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463547#discussion_r2549583351
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chuffed/package.nix b/pkgs/by-name/ch/chuffed/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://github.com/chuffed/chuffed";
> +    description = "The Chuffed CP solver";
> +    longDescription = "Chuffed is a state of the art lazy clause solver designed from the ground up with lazy clause generation in mind.";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ jaanonim ];
> +    platforms = with lib.platforms; linux;

the upstream supports mac and windows too, let's change it to all, if smth doesn't build, we'll exclude it
```suggestion
    platforms = lib.platforms.all;
```
