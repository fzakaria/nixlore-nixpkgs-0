From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: 3.8.2 -> 3.9.1
Date: Sun, 24 Aug 2025 16:49:59 +0000
Message-ID: <431685.c3218233066@nixpkgs.nixlore.dev>
In-Reply-To: <431685@nixpkgs.nixlore.dev>
References: <431685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431685#issuecomment-3218233066
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 431685`
Commit: `685bfec1b1b64969bbc17ff46d80d9a846001d6f`

---
### `x86_64-linux`

  :fast_forward: 9 packages marked as broken and skipped:

- expidus.calculator
- expidus.calculator.debug
- expidus.calculator.pubcache
- expidus.file-manager
- expidus.file-manager.debug
- expidus.file-manager.pubcache
- flutterPackages-source.v3_24
- flutterPackages-source.v3_27
- flutterPackages-source.v3_29

  :x: 5 packages failed to build:

- fvm
- fvm.pubcache
- mealie
- mealie.dist
- redisinsight

  :white_check_mark: 39 packages built:

- adw-gtk3
- ags
- cosmic-settings-daemon
- dart
- dart-sass
- dart-sass.pubcache
- discourse
- discourseAllPlugins
- domine
- domine.pubcache
- flutterPackages-source.stable
- flutterPackages-source.v3_32
- gitlab
- gitlab-ee
- homer
- hyprpanel
- jekyll
- jsonnet
- jsonnet.doc
- melos
- melos.pubcache
- multipass
- protoc-gen-dart
- protoc-gen-dart.pubcache
- quarto
- quartoMinimal
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- rustdesk-flutter
- rustdesk-flutter.debug
- rustdesk-flutter.pubcache
- shopware-cli
- unsure
- unsure.pubcache
- voicevox
- vscode-runner
- vscode-runner.pubcache

---

Error logs: `x86_64-linux`

mealie
<pre>SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:71: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:92: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:100: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:121: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:129: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:155: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:182: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:208: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:234: requires ldap service in github actions
SKIPPED [6] tests/unit_tests/test_recipe_parser.py:18: Long Running API Test - manually run when updating the parser
FAILED tests/integration_tests/test_spa.py::test_spa_serve_recipe_with_meta[True] - Failed: async def functions are not natively supported.
FAILED tests/integration_tests/test_spa.py::test_spa_serve_recipe_with_meta[False] - Failed: async def functions are not natively supported.
FAILED tests/integration_tests/test_spa.py::test_spa_serve_recipe_with_meta_invalid_data[True] - Failed: async def functions are not natively supported.
FAILED tests/integration_tests/test_spa.py::test_spa_serve_recipe_with_meta_invalid_data[False] - Failed: async def functions are not natively supported.
FAILED tests/integration_tests/test_spa.py::test_spa_service_shared_recipe_with_meta[True-True] - Failed: async def functions are not natively supported.
FAILED tests/integration_tests/test_spa.py::test_spa_service_shared_recipe_with_meta[True-False] - Failed: async def functions are not natively supported.
FAILED tests/integration_tests/test_spa.py::test_spa_service_shared_recipe_with_meta[False-True] - Failed: async def functions are not natively supported.
FAILED tests/integration_tests/test_spa.py::test_spa_service_shared_recipe_with_meta[False-False] - Failed: async def functions are not natively supported.
FAILED tests/integration_tests/test_spa.py::test_spa_service_shared_recipe_with_meta_invalid_data - Failed: async def functions are not natively supported.
9 failed, 1170 passed, 18 skipped, 145 warnings in 1647.02s (0:27:27)</pre>

redisinsight
<pre>npm error     100, 111, 110,  39, 116,  32,  97, 112, 112, 101,  97, 114,
npm error      32, 116, 111,  32, 104,  97, 118, 101,  32,  97, 110,  32,
npm error     105, 110, 116, 101, 114, 110, 101, 116,  32,  99, 111, 110,
npm error     110, 101,  99, 116, 105, 111, 110,  46,  32,  84, 114, 121,
npm error      32, 116, 104, 101,  32,  45,  45, 111, 102, 102, 108, 105,
npm error     110, 101,  32, 102, 108,  97, 103,  32, 116, 111,  32, 117,
npm error     115, 101,  32, 116, 104, 101,  32,  99,  97,  99, 104, 101,
npm error      32, 102, 111, 114,
npm error     ... 19 more items
npm error   ]
npm error }
npm error
npm error Node.js v20.19.4
npm verbose cwd /build/source
npm verbose os Linux 6.16.1
npm verbose node v20.19.4
npm verbose npm  v10.8.2
npm verbose exit 1
npm verbose code 1
npm error A complete log of this run can be found in: /build/tmp.MBimyd0U0Q/.npm/_logs/2025-08-24T12_24_26_751Z-debug-0.log</pre>
