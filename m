From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.impit: init at 0.7.1
Date: Sun, 19 Oct 2025 17:17:40 +0000
Message-ID: <451542.rc2443404794@nixpkgs.nixlore.dev>
In-Reply-To: <451542.patch.1f3ae303363f@nixpkgs.nixlore.dev>
References: <451542@nixpkgs.nixlore.dev> <451542.patch.1f3ae303363f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451542#discussion_r2443404794
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/impit/default.nix b/pkgs/development/python-modules/impit/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  pytestFlagsArray = [
> +    "-k 'not basic_client_test and not async_client_test and not test_setattr'"
> +  ];
> +
> +  meta = {
> +    description = "HTTP client with automatic browser fingerprint generation";
> +    homepage = "https://github.com/apify/impit";
> +    changelog = "https://github.com/apify/impit/releases/tag/py-${version}";

```suggestion
    changelog = "https://github.com/apify/impit/releases/tag/${src.tag}";
```
