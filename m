From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chuffed: init at 0.13.2
Date: Fri, 21 Nov 2025 10:46:28 +0000
Message-ID: <463547.rc2549346094@nixpkgs.nixlore.dev>
In-Reply-To: <463547.patch.2a4cf2bdd13c@nixpkgs.nixlore.dev>
References: <463547@nixpkgs.nixlore.dev> <463547.patch.2a4cf2bdd13c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463547#discussion_r2549346094
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chuffed/package.nix b/pkgs/by-name/ch/chuffed/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  installPhase = ''
> +    cmake --build build --target install
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/chuffed/chuffed";
> +    description = "Chuffed is a state of the art lazy clause solver designed from the ground up with lazy clause generation in mind.";

```suggestion
    description = "The Chuffed CP solver";
    longDescription = "Chuffed is a state of the art lazy clause solver designed from the ground up with lazy clause generation in mind.";
```
`description` must be short and only contain the right (`Y`) part of `X is a Y` phrase, for longer descriptions use (self-explanatory) `longDescription`
