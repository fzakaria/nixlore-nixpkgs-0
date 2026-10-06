From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headroom: init at 0.42.0
Date: Tue, 06 Oct 2026 16:55:31 +0000
Message-ID: <569784.c6021194684@nixpkgs.nixlore.dev>
In-Reply-To: <569784@nixpkgs.nixlore.dev>
References: <569784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569784#issuecomment-6021194684
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 569784`
Commit: `5b0e134b5518eb24430be5148ab90d6681b6009a`

---
### `aarch64-darwin`

  ❌ 3 packages failed to build:

- headroom
- python314Packages.headroom-ai
- python313Packages.headroom-ai

---

Error logs: `aarch64-darwin`

headroom
<pre>FAILED tests/test_cli/test_wrap_persistent.py::test_ensure_proxy_recovers_matching_persistent_deployment - AttributeError: &#x27;_Manifest&#x27; object has no attribute &#x27;runtime_kind&#x27;
FAILED tests/test_cli/test_wrap_persistent.py::test_ensure_proxy_recovers_persistent_deployment_when_socket_is_bound - AttributeError: &#x27;_Manifest&#x27; object has no attribute &#x27;runtime_kind&#x27;
FAILED tests/test_cli/test_wrap_persistent.py::test_recover_persistent_proxy_reuses_healthy_deployment - AttributeError: &#x27;_Manifest&#x27; object has no attribute &#x27;runtime_kind&#x27;
FAILED tests/test_cli/test_wrap_persistent.py::test_recover_persistent_proxy_warns_for_task_deployment - AttributeError: &#x27;TaskManifest&#x27; object has no attribute &#x27;runtime_kind&#x27;
FAILED tests/test_proxy_uds.py::test_prepare_creates_parent_owner_only - headroom.proxy.uds.UdsError: Socket path is 120 bytes, over this platform&#x27;s...
FAILED tests/test_proxy_uds.py::test_prepare_preserves_an_existing_parents_mode - headroom.proxy.uds.UdsError: Socket path is 123 bytes, over this platform&#x27;s...
FAILED tests/test_proxy_uds.py::test_prepare_only_chmods_directories_it_creates - headroom.proxy.uds.UdsError: Socket path is 129 bytes, over this platform&#x27;s...
FAILED tests/test_proxy_uds.py::test_prepare_refuses_a_world_writable_existing_parent - AssertionError: Regex pattern did not match.
FAILED tests/test_proxy_uds.py::test_prepare_accepts_a_sticky_world_writable_parent - headroom.proxy.uds.UdsError: Socket path is 123 bytes, over this platform&#x27;s...
FAILED tests/test_proxy_uds.py::test_prepare_clears_a_stale_socket - OSError: AF_UNIX path too long
FAILED tests/test_proxy_uds.py::test_prepare_refuses_a_live_socket - OSError: AF_UNIX path too long
FAILED tests/test_proxy_uds.py::test_prepare_never_deletes_a_regular_file - AssertionError: Regex pattern did not match.
FAILED tests/test_proxy_uds.py::test_remove_uds_path_is_socket_only - OSError: AF_UNIX path too long
FAILED tests/test_proxy_uds.py::test_run_server_binds_the_socket_instead_of_a_port - headroom.proxy.uds.UdsError: Socket path is 116 bytes, over this platform&#x27;s...
FAILED tests/test_proxy_uds.py::test_run_server_removes_the_socket_on_exit - headroom.proxy.uds.UdsError: Socket path is 116 bytes, over this platform&#x27;s...
= 16 failed, 15346 passed, 566 skipped, 47 deselected, 5648 warnings in 1901.07s (0:31:41) =
  File &quot;/nix/store/0kcws5blwbdyxqxjd1w8hjipz61xny3k-python3-3.14.7/lib/python3.14/socketserver.py&quot;, line 362, in finish_request
    self.RequestHandlerClass(request, client_address, self)
    ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

python314Packages.headroom-ai
<pre>FAILED tests/test_cli/test_wrap_persistent.py::test_ensure_proxy_recovers_matching_persistent_deployment - AttributeError: &#x27;_Manifest&#x27; object has no attribute &#x27;runtime_kind&#x27;
FAILED tests/test_cli/test_wrap_persistent.py::test_ensure_proxy_recovers_persistent_deployment_when_socket_is_bound - AttributeError: &#x27;_Manifest&#x27; object has no attribute &#x27;runtime_kind&#x27;
FAILED tests/test_cli/test_wrap_persistent.py::test_recover_persistent_proxy_reuses_healthy_deployment - AttributeError: &#x27;_Manifest&#x27; object has no attribute &#x27;runtime_kind&#x27;
FAILED tests/test_cli/test_wrap_persistent.py::test_recover_persistent_proxy_warns_for_task_deployment - AttributeError: &#x27;TaskManifest&#x27; object has no attribute &#x27;runtime_kind&#x27;
FAILED tests/test_proxy_uds.py::test_prepare_creates_parent_owner_only - headroom.proxy.uds.UdsError: Socket path is 120 bytes, over this platform&#x27;s...
FAILED tests/test_proxy_uds.py::test_prepare_preserves_an_existing_parents_mode - headroom.proxy.uds.UdsError: Socket path is 123 bytes, over this platform&#x27;s...
FAILED tests/test_proxy_uds.py::test_prepare_only_chmods_directories_it_creates - headroom.proxy.uds.UdsError: Socket path is 129 bytes, over this platform&#x27;s...
FAILED tests/test_proxy_uds.py::test_prepare_refuses_a_world_writable_existing_parent - AssertionError: Regex pattern did not match.
FAILED tests/test_proxy_uds.py::test_prepare_accepts_a_sticky_world_writable_parent - headroom.proxy.uds.UdsError: Socket path is 123 bytes, over this platform&#x27;s...
FAILED tests/test_proxy_uds.py::test_prepare_clears_a_stale_socket - OSError: AF_UNIX path too long
FAILED tests/test_proxy_uds.py::test_prepare_refuses_a_live_socket - OSError: AF_UNIX path too long
FAILED tests/test_proxy_uds.py::test_prepare_never_deletes_a_regular_file - AssertionError: Regex pattern did not match.
FAILED tests/test_proxy_uds.py::test_remove_uds_path_is_socket_only - OSError: AF_UNIX path too long
FAILED tests/test_proxy_uds.py::test_run_server_binds_the_socket_instead_of_a_port - headroom.proxy.uds.UdsError: Socket path is 116 bytes, over this platform&#x27;s...
FAILED tests/test_proxy_uds.py::test_run_server_removes_the_socket_on_exit - headroom.proxy.uds.UdsError: Socket path is 116 bytes, over this platform&#x27;s...
= 16 failed, 15346 passed, 566 skipped, 47 deselected, 5649 warnings in 1901.04s (0:31:41) =
  File &quot;/nix/store/0kcws5blwbdyxqxjd1w8hjipz61xny3k-python3-3.14.7/lib/python3.14/socketserver.py&quot;, line 766, in __init__
    self.handle()
    ~~~~~~~~~~~^^
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

python313Packages.headroom-ai
<pre>FAILED tests/test_cli/test_wrap_persistent.py::test_ensure_proxy_recovers_matching_persistent_deployment - AttributeError: &#x27;_Manifest&#x27; object has no attribute &#x27;runtime_kind&#x27;
FAILED tests/test_cli/test_wrap_persistent.py::test_ensure_proxy_recovers_persistent_deployment_when_socket_is_bound - AttributeError: &#x27;_Manifest&#x27; object has no attribute &#x27;runtime_kind&#x27;
FAILED tests/test_cli/test_wrap_persistent.py::test_recover_persistent_proxy_reuses_healthy_deployment - AttributeError: &#x27;_Manifest&#x27; object has no attribute &#x27;runtime_kind&#x27;
FAILED tests/test_cli/test_wrap_persistent.py::test_recover_persistent_proxy_warns_for_task_deployment - AttributeError: &#x27;TaskManifest&#x27; object has no attribute &#x27;runtime_kind&#x27;
FAILED tests/test_proxy_uds.py::test_prepare_creates_parent_owner_only - headroom.proxy.uds.UdsError: Socket path is 119 bytes, over this platform&#x27;s...
FAILED tests/test_proxy_uds.py::test_prepare_preserves_an_existing_parents_mode - headroom.proxy.uds.UdsError: Socket path is 122 bytes, over this platform&#x27;s...
FAILED tests/test_proxy_uds.py::test_prepare_only_chmods_directories_it_creates - headroom.proxy.uds.UdsError: Socket path is 128 bytes, over this platform&#x27;s...
FAILED tests/test_proxy_uds.py::test_prepare_refuses_a_world_writable_existing_parent - AssertionError: Regex pattern did not match.
FAILED tests/test_proxy_uds.py::test_prepare_accepts_a_sticky_world_writable_parent - headroom.proxy.uds.UdsError: Socket path is 122 bytes, over this platform&#x27;s...
FAILED tests/test_proxy_uds.py::test_prepare_clears_a_stale_socket - OSError: AF_UNIX path too long
FAILED tests/test_proxy_uds.py::test_prepare_refuses_a_live_socket - OSError: AF_UNIX path too long
FAILED tests/test_proxy_uds.py::test_prepare_never_deletes_a_regular_file - AssertionError: Regex pattern did not match.
FAILED tests/test_proxy_uds.py::test_remove_uds_path_is_socket_only - OSError: AF_UNIX path too long
FAILED tests/test_proxy_uds.py::test_run_server_binds_the_socket_instead_of_a_port - headroom.proxy.uds.UdsError: Socket path is 115 bytes, over this platform&#x27;s...
FAILED tests/test_proxy_uds.py::test_run_server_removes_the_socket_on_exit - headroom.proxy.uds.UdsError: Socket path is 115 bytes, over this platform&#x27;s...
= 16 failed, 15346 passed, 566 skipped, 47 deselected, 5646 warnings in 1867.70s (0:31:07) =
  File &quot;/nix/store/ydlh8id2c98nnlhiy87hwhalg501p1j5-python3-3.13.15/lib/python3.13/socketserver.py&quot;, line 362, in finish_request
    self.RequestHandlerClass(request, client_address, self)
    ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>
