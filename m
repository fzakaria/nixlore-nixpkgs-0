From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pydantic-ai-harness: init at 2.54.0 ; python3Packages.{pydantic-ai-slim,pydantic-graph}: 2.31.1 -> 2.54.0
Date: Wed, 14 Oct 2026 16:54:19 +0000
Message-ID: <567683.rc4273740101@nixpkgs.nixlore.dev>
In-Reply-To: <567683.patch.2fef951ba2fa@nixpkgs.nixlore.dev>
References: <567683@nixpkgs.nixlore.dev> <567683.patch.2fef951ba2fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567683#discussion_r4273740101
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic-ai-harness/default.nix b/pkgs/development/python-modules/pydantic-ai-harness/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    "json-repair"
> +  ];
> +
> +  pythonImportsCheck = [ "pydantic_ai_harness" ];
> +
> +  meta = {
> +    description = "The official capability library and harness for Pydantic AI";
> +    homepage = "https://github.com/pydantic/pydantic-ai";

```suggestion
    homepage = "https://github.com/pydantic/pydantic-ai/tree/main/src/pydantic_ai_harness";
```
