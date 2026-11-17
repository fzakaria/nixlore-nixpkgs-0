From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unstructured-client: 0.46.4 -> 0.47.0
Date: Tue, 17 Nov 2026 17:10:50 +0000
Message-ID: <589517.rc4603096256@nixpkgs.nixlore.dev>
In-Reply-To: <589517.patch.89e7e71238f4@nixpkgs.nixlore.dev>
References: <589517@nixpkgs.nixlore.dev> <589517.patch.89e7e71238f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589517#discussion_r4603096256
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unstructured-client/default.nix b/pkgs/development/python-modules/unstructured-client/default.nix
> @@ -61,6 +64,18 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    #   +  where 1 = len([<Request('GET', 'http://test.invalid')>])
> +    "test_declared_retry_verdict"
> +  ];
> +
> +  __darwinAllowLocalNetworking = true;
> +
>    meta = {
>      changelog = "https://github.com/Unstructured-IO/unstructured-python-client/blob/${finalAttrs.src.tag}/RELEASES.md";

I just noticed that this 404s anyway.

```suggestion
    changelog = "https://github.com/Unstructured-IO/unstructured-python-client/blob/${finalAttrs.src.tag}/CHANGELOG.md";
```
