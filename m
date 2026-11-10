From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] home-assistant: 2026.10.4 -> 2026.11.1
Date: Tue, 10 Nov 2026 20:01:25 +0000
Message-ID: <583840.rc4529853373@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840#discussion_r4529853373
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiobotocore/3_7.nix b/pkgs/development/python-modules/aiobotocore/3_7.nix
> @@ -0,0 +1,122 @@
> [...]
> +  __darwinAllowLocalNetworking = true;
> +
> +  meta = {
> +    description = "Python client for amazon services";
> +    homepage = "https://github.com/aio-libs/aiobotocore";
> +    changelog = "https://github.com/aio-libs/aiobotocore/blob/${src.tag}/CHANGES.rst";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ teh ];

We shouldn't put the burden on someone else.
