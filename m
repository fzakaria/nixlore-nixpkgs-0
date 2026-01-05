From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.grpclib: 0.4.8 -> 0.4.9
Date: Mon, 05 Jan 2026 14:16:15 +0000
Message-ID: <476105.c3710617659@nixpkgs.nixlore.dev>
In-Reply-To: <476105@nixpkgs.nixlore.dev>
References: <476105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476105#issuecomment-3710617659
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 476105`
Commit: `07e50c8a19565f277dc98b0674d0ecc8ae774d7f`

---
### `x86_64-linux`

  :x: 20 packages failed to build:

- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.kagglehub
- python313Packages.kagglehub.dist
- python313Packages.model-signing
- python313Packages.model-signing.dist
- python313Packages.sigstore
- python313Packages.sigstore.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.betterproto
- python314Packages.betterproto.dist
- python314Packages.kagglehub
- python314Packages.kagglehub.dist
- python314Packages.model-signing
- python314Packages.model-signing.dist
- python314Packages.sigstore
- python314Packages.sigstore-protobuf-specs
- python314Packages.sigstore-protobuf-specs.dist
- python314Packages.sigstore.dist

  :white_check_mark: 20 packages built:

- python313Packages.betterproto
- python313Packages.betterproto-fw
- python313Packages.betterproto-fw.dist
- python313Packages.betterproto.dist
- python313Packages.fireworks-ai
- python313Packages.fireworks-ai.dist
- python313Packages.grpclib
- python313Packages.grpclib.dist
- python313Packages.langchain-fireworks
- python313Packages.langchain-fireworks.dist
- python313Packages.sigstore-protobuf-specs
- python313Packages.sigstore-protobuf-specs.dist
- python314Packages.betterproto-fw
- python314Packages.betterproto-fw.dist
- python314Packages.fireworks-ai
- python314Packages.fireworks-ai.dist
- python314Packages.grpclib
- python314Packages.grpclib.dist
- python314Packages.langchain-fireworks
- python314Packages.langchain-fireworks.dist

---

Error logs: `x86_64-linux`

python314Packages.betterproto
<pre>                # field presence). For setting the default we really don&#x27;t care
                # what kind of field it is.
                return type(None)
            if t.__origin__ is list:
                # This is some kind of list (repeated) field.
                return list
            if t.__origin__ is dict:
                # This is some kind of map (dict in Python).
                return dict
            return t
&gt;       if issubclass(t, Enum):
           ^^^^^^^^^^^^^^^^^^^
E       TypeError: issubclass() arg 1 must be a class

/nix/store/0w8p28inxvsbmikx044zbr2pxzq43qzd-python3.14-betterproto-2.0.0b7/lib/python3.14/site-packages/betterproto/__init__.py:1191: TypeError
=========================== short test summary info ============================
FAILED tests/test_inputs.py::test_message_can_instantiated[namespace_builtin_types] - TypeError: issubclass() arg 1 must be a class
FAILED tests/test_inputs.py::test_message_equality[namespace_builtin_types] - TypeError: issubclass() arg 1 must be a class
FAILED tests/test_inputs.py::test_message_json[namespace_builtin_types] - TypeError: issubclass() arg 1 must be a class
= 3 failed, 653 passed, 5 skipped, 36 deselected, 16 xfailed, 7 xpassed in 3.49s =</pre>
