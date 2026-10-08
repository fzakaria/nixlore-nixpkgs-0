From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] python3Packages.openai: 2.53.0 -> 3.14.1
Date: Thu, 08 Oct 2026 04:36:22 +0000
Message-ID: <564353.rc4214725358@nixpkgs.nixlore.dev>
In-Reply-To: <564353@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353#discussion_r4214725358
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openinference-instrumentation/default.nix b/pkgs/development/python-modules/openinference-instrumentation/default.nix
> @@ -35,6 +36,7 @@ buildPythonPackage (finalAttrs: {
>    build-system = [ hatchling ];
>  
>    dependencies = [
> +    httpx2

```suggestion
```
It's not in https://github.com/Arize-ai/openinference/blob/python-openinference-instrumentation-v0.1.57/python/openinference-instrumentation/pyproject.toml#L27-L32.
