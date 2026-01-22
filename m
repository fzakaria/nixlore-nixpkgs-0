From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snowflake-cli: 3.11.0 -> 3.13.1
Date: Thu, 22 Jan 2026 06:13:51 +0000
Message-ID: <445841.c3782675775@nixpkgs.nixlore.dev>
In-Reply-To: <445841@nixpkgs.nixlore.dev>
References: <445841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445841#issuecomment-3782675775
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 445841`
Commit: `c0495c9f0c195384dc42a4587c246170b9915ba8`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- snowflake-cli
- snowflake-cli.dist

---

Error logs: `x86_64-linux`

snowflake-cli
<pre>    class SuccessResponse(BaseModel):

tests/cortex/test_cortex_commands.py::test_if_search_raises_exception_for_312
  /nix/store/gqlzjbvdza75d6ipa9jsyldzmlgq3ic9-python3.13-snowflake-core-1.8.0/lib/python3.13/site-packages/snowflake/core/procedure/_generated/models/argument.py:25: PydanticDeprecatedSince20: Support for class-based `config` is deprecated, use ConfigDict instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/
    class Argument(BaseModel):

tests/cortex/test_cortex_commands.py::test_if_search_raises_exception_for_312
  /nix/store/gqlzjbvdza75d6ipa9jsyldzmlgq3ic9-python3.13-snowflake-core-1.8.0/lib/python3.13/site-packages/snowflake/core/procedure/_generated/models/function_language.py:28: PydanticDeprecatedSince20: Support for class-based `config` is deprecated, use ConfigDict instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/
    class FunctionLanguage(BaseModel):

tests/cortex/test_cortex_commands.py::test_if_search_raises_exception_for_312
  /nix/store/gqlzjbvdza75d6ipa9jsyldzmlgq3ic9-python3.13-snowflake-core-1.8.0/lib/python3.13/site-packages/snowflake/core/procedure/_generated/models/base_language.py:29: PydanticDeprecatedSince20: Support for class-based `config` is deprecated, use ConfigDict instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/
    class BaseLanguage(FunctionLanguage):

tests/cortex/test_cortex_commands.py::test_if_search_raises_exception_for_312
  /nix/store/gqlzjbvdza75d6ipa9jsyldzmlgq3ic9-python3.13-snowflake-core-1.8.0/lib/python3.13/site-packages/snowflake/core/procedure/_generated/models/call_argument.py:25: PydanticDeprecatedSince20: Support for class-based `config` is deprecated, use ConfigDict instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/
    class CallArgument(BaseModel):

tests/cortex/test_cortex_commands.py::test_if_search_raises_exception_for_312
  /nix/store/gqlzjbvdza75d6ipa9jsyldzmlgq3ic9-python3.13-snowflake-core-1.8.0/lib/python3.13/site-packages/snowflake/co</pre>
