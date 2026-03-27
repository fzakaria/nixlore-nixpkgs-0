From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.modal: init at 1.3.5
Date: Fri, 27 Mar 2026 12:12:09 +0000
Message-ID: <493089.c4142165820@nixpkgs.nixlore.dev>
In-Reply-To: <493089@nixpkgs.nixlore.dev>
References: <493089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493089#issuecomment-4142165820
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 493089`
Commit: `673140f5a08c4d4e26bd6fe6591f9be82611e77e`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.modal
- python313Packages.modal.dist
- python314Packages.modal
- python314Packages.modal.dist

  :white_check_mark: 8 packages built:

- python313Packages.synchronicity
- python313Packages.synchronicity.dist
- python313Packages.types-certifi
- python313Packages.types-certifi.dist
- python314Packages.synchronicity
- python314Packages.synchronicity.dist
- python314Packages.types-certifi
- python314Packages.types-certifi.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.modal
- python313Packages.modal.dist
- python314Packages.modal
- python314Packages.modal.dist

  :white_check_mark: 8 packages built:

- python313Packages.synchronicity
- python313Packages.synchronicity.dist
- python313Packages.types-certifi
- python313Packages.types-certifi.dist
- python314Packages.synchronicity
- python314Packages.synchronicity.dist
- python314Packages.types-certifi
- python314Packages.types-certifi.dist

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- python313Packages.modal
- python313Packages.modal.dist
- python314Packages.modal
- python314Packages.modal.dist

  :white_check_mark: 8 packages built:

- python313Packages.synchronicity
- python313Packages.synchronicity.dist
- python313Packages.types-certifi
- python313Packages.types-certifi.dist
- python314Packages.synchronicity
- python314Packages.synchronicity.dist
- python314Packages.types-certifi
- python314Packages.types-certifi.dist

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- python313Packages.modal
- python313Packages.modal.dist
- python313Packages.synchronicity
- python313Packages.synchronicity.dist
- python314Packages.modal
- python314Packages.modal.dist

  :white_check_mark: 6 packages built:

- python313Packages.types-certifi
- python313Packages.types-certifi.dist
- python314Packages.synchronicity
- python314Packages.synchronicity.dist
- python314Packages.types-certifi
- python314Packages.types-certifi.dist

---

Error logs: `x86_64-linux`

python313Packages.modal
<pre>adding &#x27;modal_proto/task_command_router_pb2.py&#x27;
adding &#x27;modal_proto/task_command_router_pb2.pyi&#x27;
adding &#x27;modal_proto/task_command_router_pb2_grpc.py&#x27;
adding &#x27;modal_proto/task_command_router_pb2_grpc.pyi&#x27;
adding &#x27;modal_version/__init__.py&#x27;
adding &#x27;modal_version/__main__.py&#x27;
adding &#x27;modal-1.3.5.dist-info/METADATA&#x27;
adding &#x27;modal-1.3.5.dist-info/WHEEL&#x27;
adding &#x27;modal-1.3.5.dist-info/entry_points.txt&#x27;
adding &#x27;modal-1.3.5.dist-info/top_level.txt&#x27;
adding &#x27;modal-1.3.5.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built modal-1.3.5-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for modal-1.3.5-py3-none-any.whl
  - protobuf!=4.24.0,&lt;7.0,&gt;=3.19 not satisfied by version 7.34.0</pre>

---

Error logs: `aarch64-linux`

python313Packages.modal
<pre>adding &#x27;modal_proto/task_command_router_grpc.py&#x27;
adding &#x27;modal_proto/task_command_router_pb2.py&#x27;
adding &#x27;modal_proto/task_command_router_pb2.pyi&#x27;
adding &#x27;modal_proto/task_command_router_pb2_grpc.py&#x27;
adding &#x27;modal_proto/task_command_router_pb2_grpc.pyi&#x27;
adding &#x27;modal_version/__init__.py&#x27;
adding &#x27;modal_version/__main__.py&#x27;
adding &#x27;modal-1.3.5.dist-info/METADATA&#x27;
adding &#x27;modal-1.3.5.dist-info/WHEEL&#x27;
adding &#x27;modal-1.3.5.dist-info/entry_points.txt&#x27;
adding &#x27;modal-1.3.5.dist-info/top_level.txt&#x27;
adding &#x27;modal-1.3.5.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built modal-1.3.5-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for modal-1.3.5-py3-none-any.whl
  - protobuf!=4.24.0,&lt;7.0,&gt;=3.19 not satisfied by version 7.34.0</pre>

---

Error logs: `x86_64-darwin`

python313Packages.modal
<pre>adding &#x27;modal_proto/task_command_router_grpc.py&#x27;
adding &#x27;modal_proto/task_command_router_pb2.py&#x27;
adding &#x27;modal_proto/task_command_router_pb2.pyi&#x27;
adding &#x27;modal_proto/task_command_router_pb2_grpc.py&#x27;
adding &#x27;modal_proto/task_command_router_pb2_grpc.pyi&#x27;
adding &#x27;modal_version/__init__.py&#x27;
adding &#x27;modal_version/__main__.py&#x27;
adding &#x27;modal-1.3.5.dist-info/METADATA&#x27;
adding &#x27;modal-1.3.5.dist-info/WHEEL&#x27;
adding &#x27;modal-1.3.5.dist-info/entry_points.txt&#x27;
adding &#x27;modal-1.3.5.dist-info/top_level.txt&#x27;
adding &#x27;modal-1.3.5.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-x86_64/wheel
Successfully built modal-1.3.5-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for modal-1.3.5-py3-none-any.whl
  - protobuf!=4.24.0,&lt;7.0,&gt;=3.19 not satisfied by version 7.34.0</pre>

---

Error logs: `aarch64-darwin`

python313Packages.synchronicity
<pre>______________________________ test_multithreaded ______________________________

synchronizer = &lt;synchronicity.synchronizer.Synchronizer object at 0x1048bd220&gt;
n_threads = 20

    def test_multithreaded(synchronizer, n_threads=20):
        f_s = synchronizer.create_blocking(f)

        t0 = time.time()
        with concurrent.futures.ThreadPoolExecutor(max_workers=n_threads) as executor:
            ret = list(executor.map(f_s, range(n_threads)))
&gt;       assert 1.0 &lt;= time.time() - t0 &lt; 1.2
E       assert (1774613293.4430778 - 1774613288.5454972) &lt; 1.2
E        +  where 1774613293.4430778 = &lt;built-in function time&gt;()
E        +    where &lt;built-in function time&gt; = time.time

test/threading_test.py:26: AssertionError
=========================== short test summary info ============================
FAILED test/threading_test.py::test_multithreaded - assert (1774613293.4430778 - 1774613288.5454972) &lt; 1.2
=========== 1 failed, 145 passed, 3 skipped, 20 deselected in 43.68s ===========</pre>

python314Packages.modal
<pre>adding &#x27;modal_proto/task_command_router_grpc.py&#x27;
adding &#x27;modal_proto/task_command_router_pb2.py&#x27;
adding &#x27;modal_proto/task_command_router_pb2.pyi&#x27;
adding &#x27;modal_proto/task_command_router_pb2_grpc.py&#x27;
adding &#x27;modal_proto/task_command_router_pb2_grpc.pyi&#x27;
adding &#x27;modal_version/__init__.py&#x27;
adding &#x27;modal_version/__main__.py&#x27;
adding &#x27;modal-1.3.5.dist-info/METADATA&#x27;
adding &#x27;modal-1.3.5.dist-info/WHEEL&#x27;
adding &#x27;modal-1.3.5.dist-info/entry_points.txt&#x27;
adding &#x27;modal-1.3.5.dist-info/top_level.txt&#x27;
adding &#x27;modal-1.3.5.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built modal-1.3.5-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for modal-1.3.5-py3-none-any.whl
  - protobuf!=4.24.0,&lt;7.0,&gt;=3.19 not satisfied by version 7.34.0</pre>
