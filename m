From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bugwarrior: 1.8.0 -> 2.0.0
Date: Sun, 07 Dec 2025 18:21:37 +0000
Message-ID: <465130.rc2596499613@nixpkgs.nixlore.dev>
In-Reply-To: <465130.r3549478008@nixpkgs.nixlore.dev>
References: <465130@nixpkgs.nixlore.dev> <465130.r3549478008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465130#discussion_r2596499613
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bugwarrior/package.nix b/pkgs/by-name/bu/bugwarrior/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +    "ExampleTest"
> +    "TestServices"
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/GothenburgBitFactory/bugwarrior";
> +    description = "Sync github, bitbucket, bugzilla, and trac issues with taskwarrior";
> +    changelog = "https://github.com/GothenburgBitFactory/bugwarrior/blob/${version}/CHANGELOG.rst";

```suggestion
    changelog = "https://github.com/GothenburgBitFactory/bugwarrior/blob/${src.tag}/CHANGELOG.rst";
```
