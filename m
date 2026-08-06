From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] palera1n: init at 2.2.1-unstable-2026-01-17
Date: Thu, 06 Aug 2026 10:31:18 +0000
Message-ID: <499940.rc3728017529@nixpkgs.nixlore.dev>
In-Reply-To: <499940.patch.6e6d96e05170@nixpkgs.nixlore.dev>
References: <499940@nixpkgs.nixlore.dev> <499940.patch.6e6d96e05170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499940#discussion_r3728017529
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/palera1n/package.nix b/pkgs/by-name/pa/palera1n/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +      "i686-linux"
> +      "armv7l-linux"
> +    ];
> +    mainProgram = "palera1n";
> +    maintainers = [ lib.maintainers.mugiwarix ];

```suggestion
    maintainers = [ lib.maintainers.mugiwarix ];
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
```
Since some precompiled files are downloaded
