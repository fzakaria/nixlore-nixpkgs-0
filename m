From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krr: 1.7.1 -> 1.28.0
Date: Sun, 29 Mar 2026 23:09:06 +0000
Message-ID: <502031.c4151276366@nixpkgs.nixlore.dev>
In-Reply-To: <502031@nixpkgs.nixlore.dev>
References: <502031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502031#issuecomment-4151276366
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502031`
Commit: [`59bd5c403937179107710e9251bf4a26a3c622fa`](https://github.com/NixOS/nixpkgs/commit/59bd5c403937179107710e9251bf4a26a3c622fa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/59bd5c403937179107710e9251bf4a26a3c622fa..pull/502031/head))
Merge: [`290930e5595c20f5509cd981e541e7eacfba8f9d`](https://github.com/NixOS/nixpkgs/commit/290930e5595c20f5509cd981e541e7eacfba8f9d)

Logs: https://github.com/JamieMagee/nixpkgs-review-gha/actions/runs/23720889546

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
  File &quot;/nix/store/a9pz1c8ychxi07nwl15by4ic77fdnwwv-python3.14-pydantic-2.12.5/lib/python3.14/site-packages/pydantic/v1/fields.py&quot;, line 504, in infer
    return cls(
        name=name,
    ...&lt;7 lines&gt;...
        field_info=field_info,
    )
  File &quot;/nix/store/a9pz1c8ychxi07nwl15by4ic77fdnwwv-python3.14-pydantic-2.12.5/lib/python3.14/site-packages/pydantic/v1/fields.py&quot;, line 434, in __init__
    self.prepare()
    ~~~~~~~~~~~~^^
  File &quot;/nix/store/a9pz1c8ychxi07nwl15by4ic77fdnwwv-python3.14-pydantic-2.12.5/lib/python3.14/site-packages/pydantic/v1/fields.py&quot;, line 544, in prepare
    self._set_default_and_type()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/a9pz1c8ychxi07nwl15by4ic77fdnwwv-python3.14-pydantic-2.12.5/lib/python3.14/site-packages/pydantic/v1/fields.py&quot;, line 576, in _set_default_and_type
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
  File &quot;/nix/store/imynf08w2ydxzwc2dr5c1289jxybnyly-python3.14-pydantic-2.12.5/lib/python3.14/site-packages/pydantic/v1/fields.py&quot;, line 504, in infer
    return cls(
        name=name,
    ...&lt;7 lines&gt;...
        field_info=field_info,
    )
  File &quot;/nix/store/imynf08w2ydxzwc2dr5c1289jxybnyly-python3.14-pydantic-2.12.5/lib/python3.14/site-packages/pydantic/v1/fields.py&quot;, line 434, in __init__
    self.prepare()
    ~~~~~~~~~~~~^^
  File &quot;/nix/store/imynf08w2ydxzwc2dr5c1289jxybnyly-python3.14-pydantic-2.12.5/lib/python3.14/site-packages/pydantic/v1/fields.py&quot;, line 544, in prepare
    self._set_default_and_type()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/imynf08w2ydxzwc2dr5c1289jxybnyly-python3.14-pydantic-2.12.5/lib/python3.14/site-packages/pydantic/v1/fields.py&quot;, line 576, in _set_default_and_type
    raise errors_.ConfigError(f&#x27;unable to infer type for attribute &quot;{self.name}&quot;&#x27;)
pydantic.v1.errors.ConfigError: unable to infer type for attribute &quot;prometheus_auth&quot;</pre>
