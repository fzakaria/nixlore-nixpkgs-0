From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asccli: init at 1.0.1
Date: Sun, 22 Mar 2026 21:56:15 +0000
Message-ID: <501799.rc2972151039@nixpkgs.nixlore.dev>
In-Reply-To: <501799.patch.cfe98c9d4cfc@nixpkgs.nixlore.dev>
References: <501799@nixpkgs.nixlore.dev> <501799.patch.cfe98c9d4cfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501799#discussion_r2972151039
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asccli/package.nix b/pkgs/by-name/as/asccli/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +      ];
> +    in
> +    [
> +      "-skip=^${builtins.concatStringsSep "$|^" skippedTests}|${builtins.concatStringsSep "|^" skippedPrefixedTests}"
> +    ];
> +
> +  meta = {
> +    description = "A fast, lightweight, and scriptable CLI for the App Store Connect API. Automate iOS, macOS, tvOS, and visionOS release workflows from your terminal, IDE, or CI/CD pipeline.";

```suggestion
    description = "Scriptable CLI for the App Store Connect API";
```
