From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.*: fix build with Darwin sandbox enabled
Date: Fri, 27 Mar 2026 10:27:22 +0000
Message-ID: <493203.c4141635888@nixpkgs.nixlore.dev>
In-Reply-To: <493203@nixpkgs.nixlore.dev>
References: <493203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493203#issuecomment-4141635888
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 493203`
Commit: `55f167d8c13d56973a4be1f39997376bca46575f`

---
### `aarch64-darwin`

  :x: 14 packages failed to build:

- datalad-gooey (python313Packages.datalad-gooey)
- datalad-gooey.dist (python313Packages.datalad-gooey.dist)
- haskellPackages.servant-hmac-auth
- haskellPackages.servant-hmac-auth.doc
- haskellPackages.servant-prometheus
- haskellPackages.servant-prometheus.doc
- haskellPackages.sydtest-servant
- haskellPackages.sydtest-servant.doc
- python313Packages.datalad-next
- python313Packages.datalad-next.dist
- python314Packages.datalad-gooey
- python314Packages.datalad-gooey.dist
- python314Packages.datalad-next
- python314Packages.datalad-next.dist

  :white_check_mark: 92 packages built:

- cachix (cachix.bin)
- datalad (python313Packages.datalad)
- datalad.dist (python313Packages.datalad.dist)
- devenv
- git-annex (haskellPackages.git-annex)
- git-annex.doc (haskellPackages.git-annex.doc)
- haskellPackages.RandomDotOrg
- haskellPackages.RandomDotOrg.doc
- haskellPackages.advent-of-code-api
- haskellPackages.advent-of-code-api.doc
- haskellPackages.arch-web
- haskellPackages.arch-web.doc
- haskellPackages.blockfrost-client
- haskellPackages.blockfrost-client-core
- haskellPackages.blockfrost-client-core.doc
- haskellPackages.blockfrost-client.doc
- haskellPackages.cachix
- haskellPackages.cachix.bin
- haskellPackages.cachix.doc
- haskellPackages.claude
- haskellPackages.claude.doc
- haskellPackages.cloudy
- haskellPackages.cloudy.doc
- haskellPackages.dap
- haskellPackages.dap.doc
- haskellPackages.docusign-base
- haskellPackages.docusign-base-minimal
- haskellPackages.docusign-base-minimal.doc
- haskellPackages.docusign-base.doc
- haskellPackages.docusign-client
- haskellPackages.docusign-client.doc
- haskellPackages.essence-of-live-coding-warp
- haskellPackages.essence-of-live-coding-warp.doc
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-agent.doc
- haskellPackages.hercules-ci-cli
- haskellPackages.hercules-ci-cli.doc
- haskellPackages.home-assistant-client
- haskellPackages.home-assistant-client.doc
- haskellPackages.jsaddle-warp
- haskellPackages.jsaddle-warp.data
- haskellPackages.jsaddle-warp.doc
- haskellPackages.notion-client
- haskellPackages.notion-client.doc
- haskellPackages.openai-hs
- haskellPackages.openai-hs.doc
- haskellPackages.openai-servant
- haskellPackages.openai-servant.doc
- haskellPackages.opencode
- haskellPackages.opencode.doc
- haskellPackages.openweathermap
- haskellPackages.openweathermap.doc
- haskellPackages.paddle
- haskellPackages.paddle.doc
- haskellPackages.pinecone
- haskellPackages.pinecone.doc
- haskellPackages.servant-auth-client
- haskellPackages.servant-auth-client.doc
- haskellPackages.servant-cli
- haskellPackages.servant-cli.doc
- haskellPackages.servant-client
- haskellPackages.servant-client.doc
- haskellPackages.servant-conduit
- haskellPackages.servant-conduit.doc
- haskellPackages.servant-elm
- haskellPackages.servant-elm.doc
- haskellPackages.servant-machines
- haskellPackages.servant-machines.doc
- haskellPackages.servant-multipart-client
- haskellPackages.servant-multipart-client.doc
- haskellPackages.servant-pipes
- haskellPackages.servant-pipes.doc
- haskellPackages.slack-web
- haskellPackages.slack-web.doc
- haskellPackages.telegram-bot-api
- haskellPackages.telegram-bot-api.doc
- haskellPackages.telegram-bot-simple
- haskellPackages.telegram-bot-simple.doc
- hci
- hci.doc
- hercules-ci-agent
- omnix
- python313Packages.git-annex-adapter
- python313Packages.git-annex-adapter.dist
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
- python314Packages.datalad
- python314Packages.datalad.dist
- python314Packages.git-annex-adapter
- python314Packages.git-annex-adapter.dist
- python314Packages.heudiconv
- python314Packages.heudiconv.dist

---

Error logs: `aarch64-darwin`

haskellPackages.servant-hmac-auth
<pre>       uncaught exception: IOException of type PermissionDenied
       Network.Socket.bind: permission denied (Operation not permitted)

  To rerun use: --match &quot;/Servant.Auth.Hmac/Hmac/with a secured server/should have the server reject the client&#x27;s insecured request and respond with a 401 status code/&quot; --seed 1691362272

  test/Servant/Auth/HmacSpec.hs:131:17:
  4) Servant.Auth.Hmac.Hmac, with an unsecured server, should have the server respond to the client and ignore the client request&#x27;s HMAC signature
       uncaught exception: IOException of type PermissionDenied
       Network.Socket.bind: permission denied (Operation not permitted)

  To rerun use: --match &quot;/Servant.Auth.Hmac/Hmac/with an unsecured server/should have the server respond to the client and ignore the client request&#x27;s HMAC signature/&quot; --seed 1691362272

Randomized with seed 1691362272

Finished in 0.0173 seconds
5 examples, 4 failures
Test suite servant-hmac-auth-test: FAIL
Test suite logged to:
dist/test/servant-hmac-auth-0.1.9-servant-hmac-auth-test.log
0 of 1 test suites (0 of 1 test cases) passed.</pre>

haskellPackages.servant-prometheus
<pre>    collects number of request [✘]
    is comprehensive [✔]
    enumerates the parts of an API correctly [✔]

Failures:

  test/Prometheus/ServantSpec.hs:55:3:
  1) Prometheus.Servant.servant-prometheus collects number of request
       uncaught exception: IOException of type PermissionDenied
       Network.Socket.bind: permission denied (Operation not permitted)

  To rerun use: --match &quot;/Prometheus.Servant/servant-prometheus/collects number of request/&quot; --seed 324050656

Randomized with seed 324050656

Finished in 0.0016 seconds
3 examples, 1 failure
Test suite spec: FAIL
Test suite logged to: dist/test/servant-prometheus-1.3.0-spec.log
0 of 1 test suites (0 of 1 test cases) passed.</pre>

python313Packages.datalad-next
<pre>ERROR datalad_next/url_operations/tests/test_file.py::test_file_url_upload - _queue.Empty
ERROR datalad_next/url_operations/tests/test_file.py::test_file_url_delete - _queue.Empty
ERROR datalad_next/url_operations/tests/test_file.py::test_file_url_upload_errors - _queue.Empty
ERROR datalad_next/url_operations/tests/test_http.py::test_custom_http_headers_via_config - _queue.Empty
ERROR datalad_next/url_operations/tests/test_http.py::test_size_less_progress_reporting - _queue.Empty
ERROR datalad_next/url_operations/tests/test_http.py::test_header_adding - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_url_download - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_url_upload - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_url_upload_from_stdin - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_url_upload_timeout - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_check_return_code - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_stat - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_delete - _queue.Empty
ERROR datalad_next/utils/tests/test_deprecated.py::test_deprecated - _queue.Empty
ERROR datalad_next/utils/tests/test_multihash.py::test_multihash - _queue.Empty
ERROR datalad_next/utils/tests/test_multihash.py::test_noophash - _queue.Empty
ERROR datalad_next/utils/tests/test_paramdictator.py::test_paramdictator - _queue.Empty
ERROR datalad_next/utils/tests/test_parse_www_authenticate.py::test_parse_www_authenticate - _queue.Empty
ERROR datalad_next/utils/tests/test_patch.py::test_patched_env - _queue.Empty
========== 38 deselected, 2 warnings, 356 errors in 311.69s (0:05:11) ==========</pre>

python314Packages.datalad-next
<pre>ERROR datalad_next/url_operations/tests/test_file.py::test_file_url_upload - _queue.Empty
ERROR datalad_next/url_operations/tests/test_file.py::test_file_url_delete - _queue.Empty
ERROR datalad_next/url_operations/tests/test_file.py::test_file_url_upload_errors - _queue.Empty
ERROR datalad_next/url_operations/tests/test_http.py::test_custom_http_headers_via_config - _queue.Empty
ERROR datalad_next/url_operations/tests/test_http.py::test_size_less_progress_reporting - _queue.Empty
ERROR datalad_next/url_operations/tests/test_http.py::test_header_adding - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_url_download - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_url_upload - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_url_upload_from_stdin - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_url_upload_timeout - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_check_return_code - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_stat - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_delete - _queue.Empty
ERROR datalad_next/utils/tests/test_deprecated.py::test_deprecated - _queue.Empty
ERROR datalad_next/utils/tests/test_multihash.py::test_multihash - _queue.Empty
ERROR datalad_next/utils/tests/test_multihash.py::test_noophash - _queue.Empty
ERROR datalad_next/utils/tests/test_paramdictator.py::test_paramdictator - _queue.Empty
ERROR datalad_next/utils/tests/test_parse_www_authenticate.py::test_parse_www_authenticate - _queue.Empty
ERROR datalad_next/utils/tests/test_patch.py::test_patched_env - _queue.Empty
========== 38 deselected, 2 warnings, 356 errors in 308.93s (0:05:08) ==========</pre>
