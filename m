From: "Sciencentistguy" <Sciencentistguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dr14_tmeter: 1.0.16 -> unstable-20250927
Date: Sat, 27 Dec 2025 15:55:49 +0000
Message-ID: <458923.rc2649200679@nixpkgs.nixlore.dev>
In-Reply-To: <458923.patch.8f58d081214c@nixpkgs.nixlore.dev>
References: <458923@nixpkgs.nixlore.dev> <458923.patch.8f58d081214c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458923#discussion_r2649200679
X-GitHub-Login: Sciencentistguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dr14_tmeter/package.nix b/pkgs/by-name/dr/dr14_tmeter/package.nix
> @@ -34,8 +33,8 @@ python3Packages.buildPythonApplication rec {
>    meta = {
>      description = "Compute the DR14 of a given audio file according to the procedure described by the Pleasurize Music Foundation";
>      mainProgram = "dr14_tmeter";
> +    homepage = "https://github.com/hboetes/dr14_t.meter";
> +    maintainers = with maintainers; [ sciencentistguy ];

```suggestion
    maintainers = with lib.maintainers; [ sciencentistguy ];
```
