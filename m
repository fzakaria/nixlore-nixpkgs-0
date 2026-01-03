From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.grpclib: 0.4.8 -> 0.4.9
Date: Sat, 03 Jan 2026 00:04:50 +0000
Message-ID: <476105.c3706503139@nixpkgs.nixlore.dev>
In-Reply-To: <476105@nixpkgs.nixlore.dev>
References: <476105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476105#issuecomment-3706503139
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476105`
Commit: [`fbb200d81ae4158c730e67dc4c0f5f3384761b09`](https://github.com/NixOS/nixpkgs/commit/fbb200d81ae4158c730e67dc4c0f5f3384761b09) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fbb200d81ae4158c730e67dc4c0f5f3384761b09..pull/476105/head))
Merge: [`9d49b00efbeed410a687b4fcec789da2469bfd5c`](https://github.com/NixOS/nixpkgs/commit/9d49b00efbeed410a687b4fcec789da2469bfd5c)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/20668808636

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
= 3 failed, 653 passed, 5 skipped, 36 deselected, 16 xfailed, 7 xpassed in 6.84s =</pre>

---
### `aarch64-linux`

  :x: 18 packages failed to build:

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

Error logs: `aarch64-linux`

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

/nix/store/jxqxc4bb16gm335v41h8zjcq4gq2ck62-python3.14-betterproto-2.0.0b7/lib/python3.14/site-packages/betterproto/__init__.py:1191: TypeError
=========================== short test summary info ============================
FAILED tests/test_inputs.py::test_message_can_instantiated[namespace_builtin_types] - TypeError: issubclass() arg 1 must be a class
FAILED tests/test_inputs.py::test_message_equality[namespace_builtin_types] - TypeError: issubclass() arg 1 must be a class
FAILED tests/test_inputs.py::test_message_json[namespace_builtin_types] - TypeError: issubclass() arg 1 must be a class
= 3 failed, 653 passed, 5 skipped, 36 deselected, 16 xfailed, 7 xpassed in 4.51s =</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 38 packages failed to build:

- python313Packages.betterproto
- python313Packages.betterproto-fw
- python313Packages.betterproto-fw.dist
- python313Packages.betterproto.dist
- python313Packages.fireworks-ai
- python313Packages.fireworks-ai.dist
- python313Packages.grpclib
- python313Packages.grpclib.dist
- python313Packages.kagglehub
- python313Packages.kagglehub.dist
- python313Packages.langchain-fireworks
- python313Packages.langchain-fireworks.dist
- python313Packages.model-signing
- python313Packages.model-signing.dist
- python313Packages.sigstore
- python313Packages.sigstore-protobuf-specs
- python313Packages.sigstore-protobuf-specs.dist
- python313Packages.sigstore.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.betterproto
- python314Packages.betterproto-fw
- python314Packages.betterproto-fw.dist
- python314Packages.betterproto.dist
- python314Packages.fireworks-ai
- python314Packages.fireworks-ai.dist
- python314Packages.grpclib
- python314Packages.grpclib.dist
- python314Packages.kagglehub
- python314Packages.kagglehub.dist
- python314Packages.langchain-fireworks
- python314Packages.langchain-fireworks.dist
- python314Packages.model-signing
- python314Packages.model-signing.dist
- python314Packages.sigstore
- python314Packages.sigstore-protobuf-specs
- python314Packages.sigstore-protobuf-specs.dist
- python314Packages.sigstore.dist

---

Error logs: `x86_64-darwin`

python313Packages.grpclib
<pre>FAILED tests/test_functional.py::test_stream_unary_simple - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_functional.py::test_stream_unary_advanced - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_functional.py::test_stream_stream_simple - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_functional.py::test_stream_stream_advanced - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_functional.py::test_ipv6 - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_memory.py::test_stream - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_ping.py::test_stream_cancel_by_ping - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_server.py::test_wait_closed - assert (set())
FAILED tests/test_server.py::test_close_twice - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127....
FAILED tests/test_utils.py::test_graceful_exit_normal_server[2] - AssertionError: assert b&#x27;&#x27; == b&#x27;Started!\n&#x27;
FAILED tests/test_utils.py::test_graceful_exit_normal_server[15] - AssertionError: assert b&#x27;&#x27; == b&#x27;Started!\n&#x27;
FAILED tests/test_utils.py::test_graceful_exit_sluggish_server[2-2] - AssertionError: assert b&#x27;&#x27; == b&#x27;Started!\n&#x27;
FAILED tests/test_utils.py::test_graceful_exit_sluggish_server[15-15] - AssertionError: assert b&#x27;&#x27; == b&#x27;Started!\n&#x27;
FAILED tests/test_utils.py::test_graceful_exit_sluggish_server[2-15] - AssertionError: assert b&#x27;&#x27; == b&#x27;Started!\n&#x27;
FAILED tests/test_utils.py::test_graceful_exit_sluggish_server[15-2] - AssertionError: assert b&#x27;&#x27; == b&#x27;Started!\n&#x27;
ERROR tests/test_reflection.py::test_file_by_filename_response - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_reflection.py::test_file_containing_symbol_response - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_reflection.py::test_list_services_response - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_reflection.py::test_file_containing_symbol_response_custom_pool - PermissionError: [Errno 1] Operation not permitted
21 failed, 191 passed, 4 errors in 10.48s</pre>

python314Packages.grpclib
<pre>FAILED tests/test_utils.py::test_graceful_exit_sluggish_server[15-2] - AssertionError: assert b&#x27;&#x27; == b&#x27;Started!\n&#x27;
ERROR tests/test_reflection.py::test_file_by_filename_response - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_reflection.py::test_file_containing_symbol_response - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_reflection.py::test_list_services_response - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_reflection.py::test_file_containing_symbol_response_custom_pool - PermissionError: [Errno 1] Operation not permitted
21 failed, 191 passed, 4 errors in 17.64s
Task exception was never retrieved
future: &lt;Task finished name=&#x27;Task-432&#x27; coro=&lt;serve_forever() done, defined at /nix/build/nix-11444-816333962/source/tests/test_server.py:8&gt; exception=PermissionError(1, &quot;error while attempting to bind on address (&#x27;127.0.0.1&#x27;, 0): [errno 1] operation not permitted&quot;)&gt;
Traceback (most recent call last):
  File &quot;/nix/build/nix-11444-816333962/source/tests/test_server.py&quot;, line 9, in serve_forever
    await server.start(&#x27;127.0.0.1&#x27;)
  File &quot;/nix/build/nix-11444-816333962/source/grpclib/server.py&quot;, line 710, in start
    self._server = await self._loop.create_server(  # type: ignore
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    ...&lt;6 lines&gt;...
    )
    ^
  File &quot;/nix/store/370kbw2s80x3i45jnmvxqc262ba9svib-python3-3.14.2/lib/python3.14/asyncio/base_events.py&quot;, line 1627, in create_server
    raise OSError(err.errno, msg) from None
PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127.0.0.1&#x27;, 0): [errno 1] operation not permitted</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 38 packages failed to build:

- python313Packages.betterproto
- python313Packages.betterproto-fw
- python313Packages.betterproto-fw.dist
- python313Packages.betterproto.dist
- python313Packages.fireworks-ai
- python313Packages.fireworks-ai.dist
- python313Packages.grpclib
- python313Packages.grpclib.dist
- python313Packages.kagglehub
- python313Packages.kagglehub.dist
- python313Packages.langchain-fireworks
- python313Packages.langchain-fireworks.dist
- python313Packages.model-signing
- python313Packages.model-signing.dist
- python313Packages.sigstore
- python313Packages.sigstore-protobuf-specs
- python313Packages.sigstore-protobuf-specs.dist
- python313Packages.sigstore.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.betterproto
- python314Packages.betterproto-fw
- python314Packages.betterproto-fw.dist
- python314Packages.betterproto.dist
- python314Packages.fireworks-ai
- python314Packages.fireworks-ai.dist
- python314Packages.grpclib
- python314Packages.grpclib.dist
- python314Packages.kagglehub
- python314Packages.kagglehub.dist
- python314Packages.langchain-fireworks
- python314Packages.langchain-fireworks.dist
- python314Packages.model-signing
- python314Packages.model-signing.dist
- python314Packages.sigstore
- python314Packages.sigstore-protobuf-specs
- python314Packages.sigstore-protobuf-specs.dist
- python314Packages.sigstore.dist

---

Error logs: `aarch64-darwin`

python313Packages.grpclib
<pre>FAILED tests/test_functional.py::test_stream_unary_simple - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_functional.py::test_stream_unary_advanced - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_functional.py::test_stream_stream_simple - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_functional.py::test_stream_stream_advanced - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_functional.py::test_ipv6 - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_memory.py::test_stream - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_ping.py::test_stream_cancel_by_ping - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_server.py::test_wait_closed - assert (set())
FAILED tests/test_server.py::test_close_twice - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127....
FAILED tests/test_utils.py::test_graceful_exit_normal_server[2] - AssertionError: assert b&#x27;&#x27; == b&#x27;Started!\n&#x27;
FAILED tests/test_utils.py::test_graceful_exit_normal_server[15] - AssertionError: assert b&#x27;&#x27; == b&#x27;Started!\n&#x27;
FAILED tests/test_utils.py::test_graceful_exit_sluggish_server[2-2] - AssertionError: assert b&#x27;&#x27; == b&#x27;Started!\n&#x27;
FAILED tests/test_utils.py::test_graceful_exit_sluggish_server[15-15] - AssertionError: assert b&#x27;&#x27; == b&#x27;Started!\n&#x27;
FAILED tests/test_utils.py::test_graceful_exit_sluggish_server[2-15] - AssertionError: assert b&#x27;&#x27; == b&#x27;Started!\n&#x27;
FAILED tests/test_utils.py::test_graceful_exit_sluggish_server[15-2] - AssertionError: assert b&#x27;&#x27; == b&#x27;Started!\n&#x27;
ERROR tests/test_reflection.py::test_file_by_filename_response - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_reflection.py::test_file_containing_symbol_response - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_reflection.py::test_list_services_response - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_reflection.py::test_file_containing_symbol_response_custom_pool - PermissionError: [Errno 1] Operation not permitted
21 failed, 191 passed, 4 errors in 4.71s</pre>

python314Packages.grpclib
<pre>FAILED tests/test_utils.py::test_graceful_exit_sluggish_server[15-2] - AssertionError: assert b&#x27;&#x27; == b&#x27;Started!\n&#x27;
ERROR tests/test_reflection.py::test_file_by_filename_response - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_reflection.py::test_file_containing_symbol_response - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_reflection.py::test_list_services_response - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_reflection.py::test_file_containing_symbol_response_custom_pool - PermissionError: [Errno 1] Operation not permitted
21 failed, 191 passed, 4 errors in 4.40s
Task exception was never retrieved
future: &lt;Task finished name=&#x27;Task-432&#x27; coro=&lt;serve_forever() done, defined at /nix/build/nix-4328-354255725/source/tests/test_server.py:8&gt; exception=PermissionError(1, &quot;error while attempting to bind on address (&#x27;127.0.0.1&#x27;, 0): [errno 1] operation not permitted&quot;)&gt;
Traceback (most recent call last):
  File &quot;/nix/build/nix-4328-354255725/source/tests/test_server.py&quot;, line 9, in serve_forever
    await server.start(&#x27;127.0.0.1&#x27;)
  File &quot;/nix/build/nix-4328-354255725/source/grpclib/server.py&quot;, line 710, in start
    self._server = await self._loop.create_server(  # type: ignore
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    ...&lt;6 lines&gt;...
    )
    ^
  File &quot;/nix/store/0iw3akzx6ygiqzpxi9s422sc2fl6190g-python3-3.14.2/lib/python3.14/asyncio/base_events.py&quot;, line 1627, in create_server
    raise OSError(err.errno, msg) from None
PermissionError: [Errno 1] error while attempting to bind on address (&#x27;127.0.0.1&#x27;, 0): [errno 1] operation not permitted</pre>
