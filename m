From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smithy: init at 1.68.0
Date: Tue, 28 Oct 2025 11:34:52 +0000
Message-ID: <455938.rc2469195388@nixpkgs.nixlore.dev>
In-Reply-To: <455938@nixpkgs.nixlore.dev>
References: <455938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455938#discussion_r2469195388
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smithy/package.nix b/pkgs/by-name/sm/smithy/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  ];
> +
> +  buildInputs = [ jre ];
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = finalAttrs.finalPackage;
> +    command = "smithy --version";
> +    version = "1.63.0";

```suggestion
    inherit (finalAttrs) version;
```
