From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krr: 1.7.1 -> 1.28.0
Date: Mon, 11 May 2026 18:31:07 +0000
Message-ID: <502031.c4423631645@nixpkgs.nixlore.dev>
In-Reply-To: <502031@nixpkgs.nixlore.dev>
References: <502031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502031#issuecomment-4423631645
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502031`
Commit: [`ed2d998058a10719486a0b0cfb5646130156e012`](https://github.com/NixOS/nixpkgs/commit/ed2d998058a10719486a0b0cfb5646130156e012) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ed2d998058a10719486a0b0cfb5646130156e012..pull/502031/head))
Merge: [`be0b89ca91fab23bdb853d6d6c3107030b06a830`](https://github.com/NixOS/nixpkgs/commit/be0b89ca91fab23bdb853d6d6c3107030b06a830)

Logs: https://github.com/JamieMagee/nixpkgs-review-gha/actions/runs/25689188586

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.prometrix
- python314Packages.prometrix.dist

  :white_check_mark: 4 packages built:

- krr
- krr.dist
- python313Packages.prometrix
- python313Packages.prometrix.dist

---

Error logs: `x86_64-linux`

python314Packages.prometrix
<pre>    inferred = ModelField.infer(
        name=var_name,
    ...&lt;3 lines&gt;...
        config=config,
    )
  File &quot;/nix/store/pnal1b4c0b31cq5yfhldkzvzx612sffx-python3.14-pydantic-2.12.5/lib/python3.14/site-packages/pydantic/v1/fields.py&quot;, line 504, in infer
    return cls(
        name=name,
    ...&lt;7 lines&gt;...
        field_info=field_info,
    )
  File &quot;/nix/store/pnal1b4c0b31cq5yfhldkzvzx612sffx-python3.14-pydantic-2.12.5/lib/python3.14/site-packages/pydantic/v1/fields.py&quot;, line 434, in __init__
    self.prepare()
    ~~~~~~~~~~~~^^
  File &quot;/nix/store/pnal1b4c0b31cq5yfhldkzvzx612sffx-python3.14-pydantic-2.12.5/lib/python3.14/site-packages/pydantic/v1/fields.py&quot;, line 544, in prepare
    self._set_default_and_type()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/pnal1b4c0b31cq5yfhldkzvzx612sffx-python3.14-pydantic-2.12.5/lib/python3.14/site-packages/pydantic/v1/fields.py&quot;, line 576, in _set_default_and_type
    raise errors_.ConfigError(f&#x27;unable to infer type for attribute &quot;{self.name}&quot;&#x27;)
pydantic.v1.errors.ConfigError: unable to infer type for attribute &quot;prometheus_auth&quot;</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.prometrix
- python314Packages.prometrix.dist

  :white_check_mark: 4 packages built:

- krr
- krr.dist
- python313Packages.prometrix
- python313Packages.prometrix.dist

---

Error logs: `aarch64-linux`

python314Packages.prometrix
<pre>    inferred = ModelField.infer(
        name=var_name,
    ...&lt;3 lines&gt;...
        config=config,
    )
  File &quot;/nix/store/23ggwpgkb98xphrb8xgwn9asagr32522-python3.14-pydantic-2.12.5/lib/python3.14/site-packages/pydantic/v1/fields.py&quot;, line 504, in infer
    return cls(
        name=name,
    ...&lt;7 lines&gt;...
        field_info=field_info,
    )
  File &quot;/nix/store/23ggwpgkb98xphrb8xgwn9asagr32522-python3.14-pydantic-2.12.5/lib/python3.14/site-packages/pydantic/v1/fields.py&quot;, line 434, in __init__
    self.prepare()
    ~~~~~~~~~~~~^^
  File &quot;/nix/store/23ggwpgkb98xphrb8xgwn9asagr32522-python3.14-pydantic-2.12.5/lib/python3.14/site-packages/pydantic/v1/fields.py&quot;, line 544, in prepare
    self._set_default_and_type()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/23ggwpgkb98xphrb8xgwn9asagr32522-python3.14-pydantic-2.12.5/lib/python3.14/site-packages/pydantic/v1/fields.py&quot;, line 576, in _set_default_and_type
    raise errors_.ConfigError(f&#x27;unable to infer type for attribute &quot;{self.name}&quot;&#x27;)
pydantic.v1.errors.ConfigError: unable to infer type for attribute &quot;prometheus_auth&quot;</pre>
