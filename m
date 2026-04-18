From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xvfb: fix darwin build
Date: Sat, 18 Apr 2026 22:45:44 +0000
Message-ID: <511235.c4274705808@nixpkgs.nixlore.dev>
In-Reply-To: <511235@nixpkgs.nixlore.dev>
References: <511235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511235#issuecomment-4274705808
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511235`
Commit: `d901d0dbf2ed52470154cda951c5aef242c8f70f`

---
### `aarch64-darwin`

  :x: 28 packages failed to build:

- alttab
- i3-balance-workspace
- i3-balance-workspace.dist
- i3a
- i3a.dist
- kitti3
- kitti3.dist
- python313Packages.i3ipc
- python313Packages.i3ipc.dist
- python313Packages.sphinxcontrib-wavedrom
- python313Packages.sphinxcontrib-wavedrom.dist
- python313Packages.xcffib
- python313Packages.xcffib.dist
- python313Packages.xpybutil
- python313Packages.xpybutil.dist
- python313Packages.xvfbwrapper
- python313Packages.xvfbwrapper.dist
- python314Packages.i3ipc
- python314Packages.i3ipc.dist
- python314Packages.sphinxcontrib-wavedrom
- python314Packages.sphinxcontrib-wavedrom.dist
- python314Packages.xcffib
- python314Packages.xcffib.dist
- python314Packages.xpybutil
- python314Packages.xpybutil.dist
- python314Packages.xvfbwrapper
- python314Packages.xvfbwrapper.dist
- sway-contrib.inactive-windows-transparency

  :white_check_mark: 1 package built:

- xvfb

---

Error logs: `aarch64-darwin`

python313Packages.i3ipc
<pre>process exited early. stderr:b&quot;dyld[55995]: Library not loaded: @rpath/libgallium-26.0.5.dylib\n  Referenced from: &lt;0F5CC855-2048-3001-91ED-4E32B6940231&gt; /nix/store/q4zqcwnk5qp1bkwyxm0z7zf88r2vigm0-mesa-26.0.5/lib/libGL.1.dylib\n  Reason: no LC_RPATH&#x27;s found\n&quot;
start failed 7
process exited early. stderr:b&quot;dyld[55995]: Library not loaded: @rpath/libgallium-26.0.5.dylib\n  Referenced from: &lt;0F5CC855-2048-3001-91ED-4E32B6940231&gt; /nix/store/q4zqcwnk5qp1bkwyxm0z7zf88r2vigm0-mesa-26.0.5/lib/libGL.1.dylib\n  Reason: no LC_RPATH&#x27;s found\n&quot;
start failed 8
process exited early. stderr:b&quot;dyld[55995]: Library not loaded: @rpath/libgallium-26.0.5.dylib\n  Referenced from: &lt;0F5CC855-2048-3001-91ED-4E32B6940231&gt; /nix/store/q4zqcwnk5qp1bkwyxm0z7zf88r2vigm0-mesa-26.0.5/lib/libGL.1.dylib\n  Reason: no LC_RPATH&#x27;s found\n&quot;
start failed 9
process exited early. stderr:b&quot;dyld[55995]: Library not loaded: @rpath/libgallium-26.0.5.dylib\n  Referenced from: &lt;0F5CC855-2048-3001-91ED-4E32B6940231&gt; /nix/store/q4zqcwnk5qp1bkwyxm0z7zf88r2vigm0-mesa-26.0.5/lib/libGL.1.dylib\n  Reason: no LC_RPATH&#x27;s found\n&quot;
start failed 10
INTERNALERROR&gt; Traceback (most recent call last):
INTERNALERROR&gt;   File &quot;/nix/store/139nvrpmixj2mrqrp771plw3ksknz164-python3.13-pyvirtualdisplay-3.0/lib/python3.13/site-packages/pyvirtualdisplay/abstractdisplay.py&quot;, line 155, in start
INTERNALERROR&gt;     self._start1()
INTERNALERROR&gt;     ~~~~~~~~~~~~^^
INTERNALERROR&gt;   File &quot;/nix/store/139nvrpmixj2mrqrp771plw3ksknz164-python3.13-pyvirtualdisplay-3.0/lib/python3.13/site-packages/pyvirtualdisplay/abstractdisplay.py&quot;, line 286, in _start1
INTERNALERROR&gt;     raise XStartError(msg % self)
INTERNALERROR&gt; pyvirtualdisplay.abstractdisplay.XStartError: Failed to start process: &lt;pyvirtualdisplay.xvfb.XvfbDisplay object at 0x106964590&gt;
INTERNALERROR&gt;
INTERNALERROR&gt; During handling of the above exception, another exception occurred:
INTERNALERROR&gt;
INTERNALERROR&gt; Traceback (most recent call last):
INTERNALERROR&gt;   File &quot;/nix/store/0xm2ndxjgabk4h0j78xix5grswigdk0q-python3.13</pre>

python313Packages.xcffib
<pre>ERROR test/test_connection.py::TestConnection::test_KillClient - AssertionError: couldn&#x27;t connect to xvfb
ERROR test/test_connection.py::TestConnection::test_connect - AssertionError: couldn&#x27;t connect to xvfb
ERROR test/test_connection.py::TestConnection::test_auth_connect - AssertionError: couldn&#x27;t connect to xvfb
ERROR test/test_connection.py::TestConnection::test_build_atom_cache - AssertionError: couldn&#x27;t connect to xvfb
ERROR test/test_connection.py::TestConnection::test_wrap - AssertionError: couldn&#x27;t connect to xvfb
ERROR test/test_connection.py::TestConnection::test_unmap_window_unchecked - AssertionError: couldn&#x27;t connect to xvfb
ERROR test/test_crazy_window_script.py::TestWindow::test_the_script - AssertionError: couldn&#x27;t connect to xvfb
ERROR test/test_fakeinput.py::test_fakeinput - AssertionError: couldn&#x27;t connect to xvfb
ERROR test/test_python_code.py::TestPythonCode::test_create_ClientMessageEvent - AssertionError: couldn&#x27;t connect to xvfb
ERROR test/test_python_code.py::TestPythonCode::test_pack_from_event - AssertionError: couldn&#x27;t connect to xvfb
ERROR test/test_python_code.py::TestPythonCode::test_get_image - AssertionError: couldn&#x27;t connect to xvfb
ERROR test/test_python_code.py::TestPythonCode::test_ge_generic_event_hoist - AssertionError: couldn&#x27;t connect to xvfb
ERROR test/test_python_code.py::TestPythonCode::test_List_to_string - AssertionError: couldn&#x27;t connect to xvfb
ERROR test/test_python_code.py::TestPythonCode::test_replies_are_hashable - AssertionError: couldn&#x27;t connect to xvfb
ERROR test/test_python_code.py::TestPythonCode::test_protobj_repr_is_reasonable - AssertionError: couldn&#x27;t connect to xvfb
ERROR test/test_python_code.py::TestPythonCode::test_list_repr_of_chars_is_reasonable - AssertionError: couldn&#x27;t connect to xvfb
ERROR test/test_render.py::TestConnection::test_CreateLinearGradient - AssertionError: couldn&#x27;t connect to xvfb
ERROR test/test_xkb.py::test_query_rules_names - AssertionError: couldn&#x27;t connect to xvfb
ERROR test/test_xkb.py::test_xkb_GetMap - AssertionError: couldn&#x27;t connect to xvfb
============== 1 failed, 3 passed, 41 errors in 888.97s (0:14:48) ==============</pre>

python313Packages.xvfbwrapper
<pre>&gt;               raise RuntimeError(f&quot;Xvfb display did not open: {self.xvfb_cmd}&quot;)
E               RuntimeError: Xvfb display did not open: [&#x27;Xvfb&#x27;, &#x27;:728676393&#x27;, &#x27;-screen&#x27;, &#x27;0&#x27;, &#x27;800x680x24&#x27;]

xvfbwrapper.py:106: RuntimeError
=========================== short test summary info ============================
FAILED test_xvfb.py::TestXvfb::test_environ_keyword_isolates_environment_modification - RuntimeError: Xvfb display did not open: [&#x27;Xvfb&#x27;, &#x27;:440002135&#x27;, &#x27;-screen&#x27;, &#x27;0&#x27;, &#x27;800x680x24&#x27;]
FAILED test_xvfb.py::TestXvfb::test_start - RuntimeError: Xvfb display did not open: [&#x27;Xvfb&#x27;, &#x27;:1217293521&#x27;, &#x27;-screen&#x27;, &#x27;0&#x27;, &#x27;800x680x24&#x27;]
FAILED test_xvfb.py::TestXvfb::test_start_and_stop_as_context_manager - RuntimeError: Xvfb display did not open: [&#x27;Xvfb&#x27;, &#x27;:997603499&#x27;, &#x27;-screen&#x27;, &#x27;0&#x27;, &#x27;800x680x24&#x27;]
FAILED test_xvfb.py::TestXvfb::test_start_multiple_times - RuntimeError: Xvfb display did not open: [&#x27;Xvfb&#x27;, &#x27;:380597969&#x27;, &#x27;-screen&#x27;, &#x27;0&#x27;, &#x27;800x680x24&#x27;]
FAILED test_xvfb.py::TestXvfb::test_start_on_used_display - RuntimeError: Xvfb display did not open: [&#x27;Xvfb&#x27;, &#x27;:42&#x27;, &#x27;-screen&#x27;, &#x27;0&#x27;, &#x27;800x680x24&#x27;]
FAILED test_xvfb.py::TestXvfb::test_start_with_arbitrary_kwargs - RuntimeError: Xvfb display did not open: [&#x27;Xvfb&#x27;, &#x27;:153695392&#x27;, &#x27;-screen&#x27;, &#x27;0&#x27;, &#x27;800x680x24&#x27;, &#x27;-nolisten&#x27;, &#x27;tcp&#x27;]
FAILED test_xvfb.py::TestXvfb::test_start_with_empty_display - RuntimeError: Xvfb display did not open: [&#x27;Xvfb&#x27;, &#x27;:57361947&#x27;, &#x27;-screen&#x27;, &#x27;0&#x27;, &#x27;800x680x24&#x27;]
FAILED test_xvfb.py::TestXvfb::test_start_with_extra_args - RuntimeError: Xvfb display did not open: [&#x27;Xvfb&#x27;, &#x27;:737297714&#x27;, &#x27;-screen&#x27;, &#x27;0&#x27;, &#x27;800x680x24&#x27;, &#x27;-nocursor&#x27;, &#x27;+extension&#x27;, &#x27;RANDR&#x27;]
FAILED test_xvfb.py::TestXvfb::test_start_with_kwargs - RuntimeError: Xvfb display did not open: [&#x27;Xvfb&#x27;, &#x27;:122736805&#x27;, &#x27;-screen&#x27;, &#x27;0&#x27;, &#x27;600x600x16&#x27;]
FAILED test_xvfb.py::TestXvfb::test_start_with_specific_display - RuntimeError: Xvfb display did not open: [&#x27;Xvfb&#x27;, &#x27;:42&#x27;, &#x27;-screen&#x27;, &#x27;0&#x27;, &#x27;800x680x24&#x27;]
FAILED test_xvfb.py::TestXvfb::test_start_with_tempdir - RuntimeError: Xvfb display did not open: [&#x27;Xvfb&#x27;, &#x27;:142751431&#x27;, &#x27;-screen&#x27;, &#x27;0&#x27;, &#x27;800x680x24&#x27;]
FAILED test_xvfb.py::TestXvfb::test_start_without_existing_display - RuntimeError: Xvfb display did not open: [&#x27;Xvfb&#x27;, &#x27;:1373411026&#x27;, &#x27;-screen&#x27;, &#x27;0&#x27;, &#x27;800x680x24&#x27;]
FAILED test_xvfb.py::TestXvfb::test_stop - RuntimeError: Xvfb display did not open: [&#x27;Xvfb&#x27;, &#x27;:1850430440&#x27;, &#x27;-screen&#x27;, &#x27;0&#x27;, &#x27;800x680x24&#x27;]
FAILED test_xvfb.py::TestXvfb::test_stop_with_xquartz - RuntimeError: Xvfb display did not open: [&#x27;Xvfb&#x27;, &#x27;:728676393&#x27;, &#x27;-screen&#x27;, &#x27;0&#x27;, &#x27;800x680x24&#x27;]
================== 14 failed, 10 passed in 146.07s (0:02:26) ===================</pre>

python314Packages.i3ipc
<pre>INTERNALERROR&gt;     return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
INTERNALERROR&gt;            ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/c52vgidhrpy8khcknygyqcmis0vc3gz9-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py&quot;, line 167, in _multicall
INTERNALERROR&gt;     raise exception
INTERNALERROR&gt;   File &quot;/nix/store/c52vgidhrpy8khcknygyqcmis0vc3gz9-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py&quot;, line 121, in _multicall
INTERNALERROR&gt;     res = hook_impl.function(*args)
INTERNALERROR&gt;   File &quot;/nix/store/p38ym7xg9bvjy0iq68qxvijjzc356a09-python3.14-pytest-xvfb-3.1.1/lib/python3.14/site-packages/pytest_xvfb.py&quot;, line 135, in pytest_configure
INTERNALERROR&gt;     xvfb_instance.start()
INTERNALERROR&gt;     ~~~~~~~~~~~~~~~~~~~^^
INTERNALERROR&gt;   File &quot;/nix/store/p38ym7xg9bvjy0iq68qxvijjzc356a09-python3.14-pytest-xvfb-3.1.1/lib/python3.14/site-packages/pytest_xvfb.py&quot;, line 68, in start
INTERNALERROR&gt;     self._virtual_display.start()
INTERNALERROR&gt;     ~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
INTERNALERROR&gt;   File &quot;/nix/store/dd3lw81nlcd3qp8797qd06pg0jkzbcfa-python3.14-pyvirtualdisplay-3.0/lib/python3.14/site-packages/pyvirtualdisplay/display.py&quot;, line 72, in start
INTERNALERROR&gt;     self._obj.start()
INTERNALERROR&gt;     ~~~~~~~~~~~~~~~^^
INTERNALERROR&gt;   File &quot;/nix/store/dd3lw81nlcd3qp8797qd06pg0jkzbcfa-python3.14-pyvirtualdisplay-3.0/lib/python3.14/site-packages/pyvirtualdisplay/abstractdisplay.py&quot;, line 162, in start
INTERNALERROR&gt;     raise XStartError(
INTERNALERROR&gt;     ...&lt;2 lines&gt;...
INTERNALERROR&gt;     )
INTERNALERROR&gt; pyvirtualdisplay.abstractdisplay.XStartError: No success after 10 retries. Last stderr: b&quot;dyld[94041]: Library not loaded: @rpath/libgallium-26.0.5.dylib\n  Referenced from: &lt;0F5CC855-2048-3001-91ED-4E32B6940231&gt; /nix/store/q4zqcwnk5qp1bkwyxm0z7zf88r2vigm0-mesa-26.0.5/lib/libGL.1.dylib\n  Reason: no LC_RPATH&#x27;s found\n&quot;</pre>

python314Packages.xcffib
<pre>ERROR test/test_connection.py::TestConnection::test_KillClient - AssertionError: couldn&#x27;t connect to xvfb
ERROR test/test_connection.py::TestConnection::test_connect - AssertionError: couldn&#x27;t connect to xvfb
ERROR test/test_connection.py::TestConnection::test_auth_connect - AssertionError: couldn&#x27;t connect to xvfb
ERROR test/test_connection.py::TestConnection::test_build_atom_cache - AssertionError: couldn&#x27;t connect to xvfb
ERROR test/test_connection.py::TestConnection::test_wrap - AssertionError: couldn&#x27;t connect to xvfb
ERROR test/test_connection.py::TestConnection::test_unmap_window_unchecked - AssertionError: couldn&#x27;t connect to xvfb
ERROR test/test_crazy_window_script.py::TestWindow::test_the_script - AssertionError: couldn&#x27;t connect to xvfb
ERROR test/test_fakeinput.py::test_fakeinput - AssertionError: couldn&#x27;t connect to xvfb
ERROR test/test_python_code.py::TestPythonCode::test_create_ClientMessageEvent - AssertionError: couldn&#x27;t connect to xvfb
ERROR test/test_python_code.py::TestPythonCode::test_pack_from_event - AssertionError: couldn&#x27;t connect to xvfb
ERROR test/test_python_code.py::TestPythonCode::test_get_image - AssertionError: couldn&#x27;t connect to xvfb
ERROR test/test_python_code.py::TestPythonCode::test_ge_generic_event_hoist - AssertionError: couldn&#x27;t connect to xvfb
ERROR test/test_python_code.py::TestPythonCode::test_List_to_string - AssertionError: couldn&#x27;t connect to xvfb
ERROR test/test_python_code.py::TestPythonCode::test_replies_are_hashable - AssertionError: couldn&#x27;t connect to xvfb
ERROR test/test_python_code.py::TestPythonCode::test_protobj_repr_is_reasonable - AssertionError: couldn&#x27;t connect to xvfb
ERROR test/test_python_code.py::TestPythonCode::test_list_repr_of_chars_is_reasonable - AssertionError: couldn&#x27;t connect to xvfb
ERROR test/test_render.py::TestConnection::test_CreateLinearGradient - AssertionError: couldn&#x27;t connect to xvfb
ERROR test/test_xkb.py::test_query_rules_names - AssertionError: couldn&#x27;t connect to xvfb
ERROR test/test_xkb.py::test_xkb_GetMap - AssertionError: couldn&#x27;t connect to xvfb
============= 1 failed, 3 passed, 41 errors in 1349.84s (0:22:29) ==============</pre>

python314Packages.xvfbwrapper
<pre>&gt;               raise RuntimeError(f&quot;Xvfb display did not open: {self.xvfb_cmd}&quot;)
E               RuntimeError: Xvfb display did not open: [&#x27;Xvfb&#x27;, &#x27;:1592277798&#x27;, &#x27;-screen&#x27;, &#x27;0&#x27;, &#x27;800x680x24&#x27;]

xvfbwrapper.py:106: RuntimeError
=========================== short test summary info ============================
FAILED test_xvfb.py::TestXvfb::test_environ_keyword_isolates_environment_modification - RuntimeError: Xvfb display did not open: [&#x27;Xvfb&#x27;, &#x27;:847804195&#x27;, &#x27;-screen&#x27;, &#x27;0&#x27;, &#x27;800x680x24&#x27;]
FAILED test_xvfb.py::TestXvfb::test_start - RuntimeError: Xvfb display did not open: [&#x27;Xvfb&#x27;, &#x27;:1103094112&#x27;, &#x27;-screen&#x27;, &#x27;0&#x27;, &#x27;800x680x24&#x27;]
FAILED test_xvfb.py::TestXvfb::test_start_and_stop_as_context_manager - RuntimeError: Xvfb display did not open: [&#x27;Xvfb&#x27;, &#x27;:697145594&#x27;, &#x27;-screen&#x27;, &#x27;0&#x27;, &#x27;800x680x24&#x27;]
FAILED test_xvfb.py::TestXvfb::test_start_multiple_times - RuntimeError: Xvfb display did not open: [&#x27;Xvfb&#x27;, &#x27;:1955224778&#x27;, &#x27;-screen&#x27;, &#x27;0&#x27;, &#x27;800x680x24&#x27;]
FAILED test_xvfb.py::TestXvfb::test_start_on_used_display - RuntimeError: Xvfb display did not open: [&#x27;Xvfb&#x27;, &#x27;:42&#x27;, &#x27;-screen&#x27;, &#x27;0&#x27;, &#x27;800x680x24&#x27;]
FAILED test_xvfb.py::TestXvfb::test_start_with_arbitrary_kwargs - RuntimeError: Xvfb display did not open: [&#x27;Xvfb&#x27;, &#x27;:836577839&#x27;, &#x27;-screen&#x27;, &#x27;0&#x27;, &#x27;800x680x24&#x27;, &#x27;-nolisten&#x27;, &#x27;tcp&#x27;]
FAILED test_xvfb.py::TestXvfb::test_start_with_empty_display - RuntimeError: Xvfb display did not open: [&#x27;Xvfb&#x27;, &#x27;:1625258382&#x27;, &#x27;-screen&#x27;, &#x27;0&#x27;, &#x27;800x680x24&#x27;]
FAILED test_xvfb.py::TestXvfb::test_start_with_extra_args - RuntimeError: Xvfb display did not open: [&#x27;Xvfb&#x27;, &#x27;:176167660&#x27;, &#x27;-screen&#x27;, &#x27;0&#x27;, &#x27;800x680x24&#x27;, &#x27;-nocursor&#x27;, &#x27;+extension&#x27;, &#x27;RANDR&#x27;]
FAILED test_xvfb.py::TestXvfb::test_start_with_kwargs - RuntimeError: Xvfb display did not open: [&#x27;Xvfb&#x27;, &#x27;:1130860896&#x27;, &#x27;-screen&#x27;, &#x27;0&#x27;, &#x27;600x600x16&#x27;]
FAILED test_xvfb.py::TestXvfb::test_start_with_specific_display - RuntimeError: Xvfb display did not open: [&#x27;Xvfb&#x27;, &#x27;:42&#x27;, &#x27;-screen&#x27;, &#x27;0&#x27;, &#x27;800x680x24&#x27;]
FAILED test_xvfb.py::TestXvfb::test_start_with_tempdir - RuntimeError: Xvfb display did not open: [&#x27;Xvfb&#x27;, &#x27;:1962724741&#x27;, &#x27;-screen&#x27;, &#x27;0&#x27;, &#x27;800x680x24&#x27;]
FAILED test_xvfb.py::TestXvfb::test_start_without_existing_display - RuntimeError: Xvfb display did not open: [&#x27;Xvfb&#x27;, &#x27;:1175567094&#x27;, &#x27;-screen&#x27;, &#x27;0&#x27;, &#x27;800x680x24&#x27;]
FAILED test_xvfb.py::TestXvfb::test_stop - RuntimeError: Xvfb display did not open: [&#x27;Xvfb&#x27;, &#x27;:821780123&#x27;, &#x27;-screen&#x27;, &#x27;0&#x27;, &#x27;800x680x24&#x27;]
FAILED test_xvfb.py::TestXvfb::test_stop_with_xquartz - RuntimeError: Xvfb display did not open: [&#x27;Xvfb&#x27;, &#x27;:1592277798&#x27;, &#x27;-screen&#x27;, &#x27;0&#x27;, &#x27;800x680x24&#x27;]
================== 14 failed, 10 passed in 146.05s (0:02:26) ===================</pre>
