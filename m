From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.json-schema-to-pydantic: init at 0.4.9
Date: Fri, 06 Feb 2026 03:28:20 +0000
Message-ID: <473357.rc2772096974@nixpkgs.nixlore.dev>
In-Reply-To: <473357.patch.f8e44576119f@nixpkgs.nixlore.dev>
References: <473357@nixpkgs.nixlore.dev> <473357.patch.f8e44576119f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473357#discussion_r2772096974
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/json-schema-to-pydantic/default.nix b/pkgs/development/python-modules/json-schema-to-pydantic/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "json_schema_to_pydantic" ];
> +
> +  meta = {
> +    description = "A Python library for automatically generating Pydantic v2 models from JSON Schema definitions.";
> +    homepage = "https://github.com/richard-gyiko/json-schema-to-pydantic";
> +    changelog = "https://github.com/richard-gyiko/json-schema-to-pydantic/releases/tag/${src.tag}";

```suggestion
    changelog = "https://github.com/richard-gyiko/json-schema-to-pydantic/releases/tag/${finalAttrs.src.tag}";
```
