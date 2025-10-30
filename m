From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentrack: move to by-name, 2023.3.0 -> 2024.1.1-unstable-2025-10-29
Date: Thu, 30 Oct 2025 07:09:28 +0000
Message-ID: <456771.rc2476648907@nixpkgs.nixlore.dev>
In-Reply-To: <456771.patch.c38cd91cbba2@nixpkgs.nixlore.dev>
References: <456771@nixpkgs.nixlore.dev> <456771.patch.c38cd91cbba2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456771#discussion_r2476648907
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentrack/aruco.nix b/pkgs/by-name/op/opentrack/aruco.nix
> @@ -4,38 +4,39 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "opentrack";
>      repo = "aruco";
> -    rev = "12dc60efd61149227bd05c805208d9bcce308f6d";
> -    sha256 = "0gkrixgfbpg8pls4qqilphbz4935mg5z4p18a0vv6kclmfccw9ad";
> +    rev = "e08d336bd2c70859efd19622582817fe8eabe714";
> +    sha256 = "sha256-Wf5y//vxRWIZfOxwgZsPPTsUHliA3cbt2FOjouh4/rQ=";

You might want to change here for hash.
```suggestion
    hash = "sha256-Wf5y//vxRWIZfOxwgZsPPTsUHliA3cbt2FOjouh4/rQ=";
```
