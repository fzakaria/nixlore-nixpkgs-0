From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.slapd: fix build
Date: Sat, 11 Oct 2025 23:37:12 +0000
Message-ID: <451171.c3393736061@nixpkgs.nixlore.dev>
In-Reply-To: <451171@nixpkgs.nixlore.dev>
References: <451171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451171#issuecomment-3393736061
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451171`
Commit: [`0c9b4e07e1ac504d467c22a928a7bdd5c05f62f3`](https://github.com/NixOS/nixpkgs/commit/0c9b4e07e1ac504d467c22a928a7bdd5c05f62f3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0c9b4e07e1ac504d467c22a928a7bdd5c05f62f3..pull/451171/head))
Merge: [`d340843613834a4151c5577387c3507cf9fbda02`](https://github.com/NixOS/nixpkgs/commit/d340843613834a4151c5577387c3507cf9fbda02)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18436028250

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.slapd
- python312Packages.slapd.dist
- python313Packages.slapd
- python313Packages.slapd.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.slapd
- python312Packages.slapd.dist
- python313Packages.slapd
- python313Packages.slapd.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.slapd
- python312Packages.slapd.dist
- python313Packages.slapd
- python313Packages.slapd.dist

---

Error logs: `x86_64-darwin`

python312Packages.slapd
<pre>        sock = socket.socket()
        try:
&gt;           sock.bind((self.host, 0))
E           PermissionError: [Errno 1] Operation not permitted

self       = &lt;slapd.Slapd object at 0x10cf67170&gt;
sock       = &lt;socket.socket [closed] fd=-1, family=2, type=1, proto=0&gt;

slapd/__init__.py:278: PermissionError
============================= slowest 10 durations =============================

(10 durations &lt; 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/test_slapdobject.py::test_nominal_case - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_slapdobject.py::test_context_manager - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_slapdobject.py::test_context_manager_after_start - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_slapdobject.py::test_commands - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_slapdobject.py::test_ldapadd_config_database - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_slapdobject.py::test_return_codes - PermissionError: [Errno 1] Operation not permitted
============================== 6 failed in 1.87s ===============================</pre>

python313Packages.slapd
<pre>        sock = socket.socket()
        try:
&gt;           sock.bind((self.host, 0))
E           PermissionError: [Errno 1] Operation not permitted

self       = &lt;slapd.Slapd object at 0x10b74f650&gt;
sock       = &lt;socket.socket [closed] fd=-1, family=2, type=1, proto=0&gt;

slapd/__init__.py:278: PermissionError
============================= slowest 10 durations =============================

(10 durations &lt; 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/test_slapdobject.py::test_nominal_case - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_slapdobject.py::test_context_manager - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_slapdobject.py::test_context_manager_after_start - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_slapdobject.py::test_commands - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_slapdobject.py::test_ldapadd_config_database - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_slapdobject.py::test_return_codes - PermissionError: [Errno 1] Operation not permitted
============================== 6 failed in 1.68s ===============================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.slapd
- python312Packages.slapd.dist
- python313Packages.slapd
- python313Packages.slapd.dist

---

Error logs: `aarch64-darwin`

python312Packages.slapd
<pre>        sock = socket.socket()
        try:
&gt;           sock.bind((self.host, 0))
E           PermissionError: [Errno 1] Operation not permitted

self       = &lt;slapd.Slapd object at 0x101f856a0&gt;
sock       = &lt;socket.socket [closed] fd=-1, family=2, type=1, proto=0&gt;

slapd/__init__.py:278: PermissionError
============================= slowest 10 durations =============================

(10 durations &lt; 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/test_slapdobject.py::test_nominal_case - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_slapdobject.py::test_context_manager - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_slapdobject.py::test_context_manager_after_start - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_slapdobject.py::test_commands - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_slapdobject.py::test_ldapadd_config_database - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_slapdobject.py::test_return_codes - PermissionError: [Errno 1] Operation not permitted
============================== 6 failed in 0.81s ===============================</pre>

python313Packages.slapd
<pre>        sock = socket.socket()
        try:
&gt;           sock.bind((self.host, 0))
E           PermissionError: [Errno 1] Operation not permitted

self       = &lt;slapd.Slapd object at 0x1047e3650&gt;
sock       = &lt;socket.socket [closed] fd=-1, family=2, type=1, proto=0&gt;

slapd/__init__.py:278: PermissionError
============================= slowest 10 durations =============================

(10 durations &lt; 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/test_slapdobject.py::test_nominal_case - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_slapdobject.py::test_context_manager - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_slapdobject.py::test_context_manager_after_start - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_slapdobject.py::test_commands - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_slapdobject.py::test_ldapadd_config_database - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_slapdobject.py::test_return_codes - PermissionError: [Errno 1] Operation not permitted
============================== 6 failed in 0.79s ===============================</pre>
