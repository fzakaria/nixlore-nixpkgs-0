From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.kopf: fix build
Date: Wed, 25 Mar 2026 22:58:10 +0000
Message-ID: <502893.c4130365278@nixpkgs.nixlore.dev>
In-Reply-To: <502893@nixpkgs.nixlore.dev>
References: <502893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502893#issuecomment-4130365278
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#502893](https://github.com/NixOS/nixpkgs/pull/502893)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502893`
Commit: [`2d70f862e7371d8b52dd33b7d63490255e5915ce`](https://github.com/NixOS/nixpkgs/commit/2d70f862e7371d8b52dd33b7d63490255e5915ce) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d70f862e7371d8b52dd33b7d63490255e5915ce..pull/502893/head))
Merge: [`66f140fff2d1f3483f782b4b18eb012326e9e151`](https://github.com/NixOS/nixpkgs/commit/66f140fff2d1f3483f782b4b18eb012326e9e151)

Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/23568048113

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.kmock
- python313Packages.kmock.dist
- python313Packages.kopf
- python313Packages.kopf.dist
- python314Packages.kmock
- python314Packages.kmock.dist
- python314Packages.kopf
- python314Packages.kopf.dist

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.kmock
- python313Packages.kmock.dist
- python313Packages.kopf
- python313Packages.kopf.dist
- python314Packages.kmock
- python314Packages.kmock.dist
- python314Packages.kopf
- python314Packages.kopf.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- python313Packages.kmock
- python313Packages.kmock.dist
- python313Packages.kopf
- python313Packages.kopf.dist
- python314Packages.kmock
- python314Packages.kmock.dist
- python314Packages.kopf
- python314Packages.kopf.dist

---

Error logs: `x86_64-darwin`

python313Packages.kmock
<pre>ERROR tests/handlers/test_kubernetes.py::test_streaming_initial[global] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/handlers/test_kubernetes.py::test_streaming_initial[namespaced] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/handlers/test_kubernetes.py::test_streaming_unrelated_resources - PermissionError: [Errno 1] Operation not permitted
ERROR tests/handlers/test_kubernetes.py::test_streaming_unrelated_namespaces - PermissionError: [Errno 1] Operation not permitted
ERROR tests/handlers/test_kubernetes.py::test_lifecycle[clusterwide] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/handlers/test_kubernetes.py::test_lifecycle[namespaced] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/networking/test_listening.py::test_host_binding[0-2] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/networking/test_listening.py::test_host_binding[1-2] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/networking/test_listening.py::test_host_binding[2-2] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/networking/test_listening.py::test_port_binding - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_doc_examples.py::test_http_access - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_doc_examples.py::test_k8s_list - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_doc_examples.py::test_k8s_watch - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_doc_examples.py::test_bizzarily_complex_k8s_simulation - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_matching.py::test_the_simplest - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_matching.py::test_hardcoded_reaction - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_matching.py::test_interactive_reaction - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_matching.py::test_stateful_simulation - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_matching.py::test_cross_entangled_madness - PermissionError: [Errno 1] Operation not permitted
= 39 failed, 4920 passed, 1 skipped, 8 deselected, 3 warnings, 373 errors in 96.25s (0:01:36) =</pre>

python314Packages.kmock
<pre>ERROR tests/handlers/test_kubernetes.py::test_streaming_initial[global] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/handlers/test_kubernetes.py::test_streaming_initial[namespaced] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/handlers/test_kubernetes.py::test_streaming_unrelated_resources - PermissionError: [Errno 1] Operation not permitted
ERROR tests/handlers/test_kubernetes.py::test_streaming_unrelated_namespaces - PermissionError: [Errno 1] Operation not permitted
ERROR tests/handlers/test_kubernetes.py::test_lifecycle[clusterwide] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/handlers/test_kubernetes.py::test_lifecycle[namespaced] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/networking/test_listening.py::test_host_binding[0-2] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/networking/test_listening.py::test_host_binding[1-2] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/networking/test_listening.py::test_host_binding[2-2] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/networking/test_listening.py::test_port_binding - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_doc_examples.py::test_http_access - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_doc_examples.py::test_k8s_list - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_doc_examples.py::test_k8s_watch - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_doc_examples.py::test_bizzarily_complex_k8s_simulation - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_matching.py::test_the_simplest - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_matching.py::test_hardcoded_reaction - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_matching.py::test_interactive_reaction - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_matching.py::test_stateful_simulation - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_matching.py::test_cross_entangled_madness - PermissionError: [Errno 1] Operation not permitted
= 39 failed, 4920 passed, 1 skipped, 8 deselected, 2 warnings, 373 errors in 125.61s (0:02:05) =</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- python313Packages.kmock
- python313Packages.kmock.dist
- python313Packages.kopf
- python313Packages.kopf.dist
- python314Packages.kmock
- python314Packages.kmock.dist
- python314Packages.kopf
- python314Packages.kopf.dist

---

Error logs: `aarch64-darwin`

python313Packages.kmock
<pre>ERROR tests/handlers/test_kubernetes.py::test_streaming_initial[global] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/handlers/test_kubernetes.py::test_streaming_initial[namespaced] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/handlers/test_kubernetes.py::test_streaming_unrelated_resources - PermissionError: [Errno 1] Operation not permitted
ERROR tests/handlers/test_kubernetes.py::test_streaming_unrelated_namespaces - PermissionError: [Errno 1] Operation not permitted
ERROR tests/handlers/test_kubernetes.py::test_lifecycle[clusterwide] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/handlers/test_kubernetes.py::test_lifecycle[namespaced] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/networking/test_listening.py::test_host_binding[0-2] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/networking/test_listening.py::test_host_binding[1-2] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/networking/test_listening.py::test_host_binding[2-2] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/networking/test_listening.py::test_port_binding - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_doc_examples.py::test_http_access - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_doc_examples.py::test_k8s_list - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_doc_examples.py::test_k8s_watch - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_doc_examples.py::test_bizzarily_complex_k8s_simulation - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_matching.py::test_the_simplest - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_matching.py::test_hardcoded_reaction - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_matching.py::test_interactive_reaction - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_matching.py::test_stateful_simulation - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_matching.py::test_cross_entangled_madness - PermissionError: [Errno 1] Operation not permitted
= 39 failed, 4920 passed, 1 skipped, 8 deselected, 3 warnings, 373 errors in 40.14s =</pre>

python314Packages.kmock
<pre>ERROR tests/handlers/test_kubernetes.py::test_streaming_initial[global] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/handlers/test_kubernetes.py::test_streaming_initial[namespaced] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/handlers/test_kubernetes.py::test_streaming_unrelated_resources - PermissionError: [Errno 1] Operation not permitted
ERROR tests/handlers/test_kubernetes.py::test_streaming_unrelated_namespaces - PermissionError: [Errno 1] Operation not permitted
ERROR tests/handlers/test_kubernetes.py::test_lifecycle[clusterwide] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/handlers/test_kubernetes.py::test_lifecycle[namespaced] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/networking/test_listening.py::test_host_binding[0-2] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/networking/test_listening.py::test_host_binding[1-2] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/networking/test_listening.py::test_host_binding[2-2] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/networking/test_listening.py::test_port_binding - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_doc_examples.py::test_http_access - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_doc_examples.py::test_k8s_list - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_doc_examples.py::test_k8s_watch - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_doc_examples.py::test_bizzarily_complex_k8s_simulation - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_matching.py::test_the_simplest - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_matching.py::test_hardcoded_reaction - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_matching.py::test_interactive_reaction - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_matching.py::test_stateful_simulation - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_matching.py::test_cross_entangled_madness - PermissionError: [Errno 1] Operation not permitted
= 39 failed, 4920 passed, 1 skipped, 8 deselected, 2 warnings, 373 errors in 48.85s =</pre>
