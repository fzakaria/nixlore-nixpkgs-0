From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitmproxy: 12.1.2 -> 12.2.0
Date: Fri, 17 Oct 2025 14:52:06 +0000
Message-ID: <452556.c3415919436@nixpkgs.nixlore.dev>
In-Reply-To: <452556@nixpkgs.nixlore.dev>
References: <452556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452556#issuecomment-3415919436
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452556`
Commit: [`a2915aab1d645ac412bdd4564faaff96d505eb2d`](https://github.com/NixOS/nixpkgs/commit/a2915aab1d645ac412bdd4564faaff96d505eb2d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a2915aab1d645ac412bdd4564faaff96d505eb2d..pull/452556/head))
Merge: [`6aeccef84b82a41d080b5c08a19eef28aa9d17df`](https://github.com/NixOS/nixpkgs/commit/6aeccef84b82a41d080b5c08a19eef28aa9d17df)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/18596027721

---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- mitmproxy (python313Packages.mitmproxy)
- mitmproxy.dist (python313Packages.mitmproxy.dist)
- mitmproxy2swagger
- mitmproxy2swagger.dist
- python312Packages.mitmproxy
- python312Packages.mitmproxy.dist
- tests.pkgs-lib
- wapiti
- wapiti.dist

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- mitmproxy (python313Packages.mitmproxy)
- mitmproxy.dist (python313Packages.mitmproxy.dist)
- mitmproxy2swagger
- mitmproxy2swagger.dist
- python312Packages.mitmproxy
- python312Packages.mitmproxy.dist
- tests.pkgs-lib
- wapiti
- wapiti.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- wapiti
- wapiti.dist

  :white_check_mark: 7 packages built:

- mitmproxy (python313Packages.mitmproxy)
- mitmproxy.dist (python313Packages.mitmproxy.dist)
- mitmproxy2swagger
- mitmproxy2swagger.dist
- python312Packages.mitmproxy
- python312Packages.mitmproxy.dist
- tests.pkgs-lib

---

Error logs: `x86_64-darwin`

wapiti
<pre>
&gt;                       module = ModuleWapp(crawler, persister, options, crawler_configuration)
                                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

tests/attack/test_mod_wapp.py:1227:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
wapitiCore/attack/mod_wapp.py:159: in __init__
    os.makedirs(self.user_config_dir)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

name = &lt;AsyncMock name=&#x27;mock.CONFIG_DIR&#x27; id=&#x27;4622247520&#x27;&gt;, mode = 511
exist_ok = False

&gt;   ???
E   FileExistsError: [Errno 17] File exists: &#x27;AsyncMock/mock.CONFIG_DIR/4622247520&#x27;

&lt;frozen os&gt;:228: FileExistsError
=========================== short test summary info ============================
FAILED tests/attack/test_mod_wapp.py::test_wappalyzer_raise_on_file_does_not_exist_for_update - FileExistsError: [Errno 17] File exists: &#x27;AsyncMock/mock.CONFIG_DIR/4622247...
================ 1 failed, 342 passed, 134 deselected in 16.88s ================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- wapiti
- wapiti.dist

  :white_check_mark: 7 packages built:

- mitmproxy (python313Packages.mitmproxy)
- mitmproxy.dist (python313Packages.mitmproxy.dist)
- mitmproxy2swagger
- mitmproxy2swagger.dist
- python312Packages.mitmproxy
- python312Packages.mitmproxy.dist
- tests.pkgs-lib

---

Error logs: `aarch64-darwin`

wapiti
<pre>
&gt;                       module = ModuleWapp(crawler, persister, options, crawler_configuration)
                                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

tests/attack/test_mod_wapp.py:1227:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
wapitiCore/attack/mod_wapp.py:159: in __init__
    os.makedirs(self.user_config_dir)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

name = &lt;AsyncMock name=&#x27;mock.CONFIG_DIR&#x27; id=&#x27;4434470160&#x27;&gt;, mode = 511
exist_ok = False

&gt;   ???
E   FileExistsError: [Errno 17] File exists: &#x27;AsyncMock/mock.CONFIG_DIR/4434470160&#x27;

&lt;frozen os&gt;:228: FileExistsError
=========================== short test summary info ============================
FAILED tests/attack/test_mod_wapp.py::test_wappalyzer_raise_on_file_does_not_exist_for_update - FileExistsError: [Errno 17] File exists: &#x27;AsyncMock/mock.CONFIG_DIR/4434470...
================ 1 failed, 342 passed, 134 deselected in 11.09s ================</pre>
