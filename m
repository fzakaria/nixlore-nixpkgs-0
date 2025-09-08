From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plakar: init at 1.0.3
Date: Mon, 08 Sep 2025 06:20:07 +0000
Message-ID: <440426.rc2329244820@nixpkgs.nixlore.dev>
In-Reply-To: <440426.patch.f8d0dc70c010@nixpkgs.nixlore.dev>
References: <440426@nixpkgs.nixlore.dev> <440426.patch.f8d0dc70c010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440426#discussion_r2329244820
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plakar/package.nix b/pkgs/by-name/pl/plakar/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +        "TestBTreeScanPebble"
> +      ];
> +    in
> +    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
> +
> +  meta = {
> +    mainProgram = "plakar";
> +    description = "Backup solution powered by Kloset and ptar";

I find the About comment on the [plakar repo](https://github.com/PlakarKorp/plakar) a bit too self referencing as [Kloset](https://github.com/PlakarKorp/kloset) and [ptar](https://www.plakar.io/docs/main/commands/plakar-ptar/) are two products/technologies from the same company; how about the following for a description for this package?

```suggestion 
    description = "Encrypted, queryable backups for engineers based on an immutable data store and portable archives";
```
