From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plakar: init at 1.0.3
Date: Sat, 06 Sep 2025 13:21:37 +0000
Message-ID: <440426.rc2327382306@nixpkgs.nixlore.dev>
In-Reply-To: <440426.patch.f8d0dc70c010@nixpkgs.nixlore.dev>
References: <440426@nixpkgs.nixlore.dev> <440426.patch.f8d0dc70c010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440426#discussion_r2327382306
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plakar/package.nix b/pkgs/by-name/pl/plakar/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  # mount: fusermount: exec: "fusermount": executable file not found in $PATH
> +  checkPhase = ''
> +    go test -skip TestExecuteCmdMountDefault ./...
> +  '';
> +
> +  meta = {
> +    mainProgram = "plakar";
> +    description = "Backup solution powered by Kloset and ptar.";

```suggestion
    description = "Backup solution powered by Kloset and ptar";
```
https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
