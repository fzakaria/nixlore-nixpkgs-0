From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: fix a lot of failures with Darwin sandbox
Date: Sun, 27 Sep 2026 12:11:04 +0000
Message-ID: <513476.c5855700024@nixpkgs.nixlore.dev>
In-Reply-To: <513476@nixpkgs.nixlore.dev>
References: <513476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513476#issuecomment-5855700024
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513476 --package haskellPackages.haskell-bee-redis --package haskellPackages.monad-metrics-extensible --package haskellPackages.sydtest-servant --package haskellPackages.sydtest-wai --package haskellPackages.network --package haskellPackages.essence-of-live-coding-warp --package haskellPackages.servant-hmac-auth --package haskellPackages.keter --package haskellPackages.yesod-core --package haskellPackages.dap --package haskellPackages.cisco-spark-api --package haskellPackages.io-streams --package haskellPackages.conduit-extra --package haskellPackages.servant-auth-client --package haskellPackages.context-wai-middleware --package haskellPackages.http2 --package haskellPackages.context-http-client --package haskellPackages.om-socket --package haskellPackages.servant-client --package haskellPackages.io-streams-haproxy --package haskellPackages.http-streams --package haskellPackages.wai-token-bucket-ratelimiter --package haskellPackages.port-utils --package haskellPackages.network-wait --package haskellPackages.mysql-haskell --package haskellPackages.sydtest-yesod --package haskellPackages.streaming-commons --package haskellPackages.servant-prometheus --package haskellPackages.webex-teams-pipes --package haskellPackages.ws-chans --package haskellPackages.wai-app-file-cgi --package haskellPackages.network-transport-tcp --package haskellPackages.spacecookie --package haskellPackages.openssl-streams --package haskellPackages.http-io-streams --package haskellPackages.polysemy-webserver --package haskellPackages.snap --package haskellPackages.zeromq4-haskell --package haskellPackages.webex-teams-api --package haskellPackages.katip-wai --package haskellPackages.jsaddle-warp --package haskellPackages.wai-make-assets`
Commit: `48f5c78ce82564cc3616537470b553dc0be65c78`

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- haskellPackages.om-socket
- haskellPackages.spacecookie
- haskellPackages.wai-app-file-cgi
- haskellPackages.wai-make-assets

  :white_check_mark: 38 packages built:

- haskellPackages.cisco-spark-api
- haskellPackages.conduit-extra
- haskellPackages.context-http-client
- haskellPackages.context-wai-middleware
- haskellPackages.dap
- haskellPackages.essence-of-live-coding-warp
- haskellPackages.haskell-bee-redis
- haskellPackages.http-io-streams
- haskellPackages.http-streams
- haskellPackages.http2
- haskellPackages.io-streams
- haskellPackages.io-streams-haproxy
- haskellPackages.jsaddle-warp
- haskellPackages.katip-wai
- haskellPackages.keter
- haskellPackages.monad-metrics-extensible
- haskellPackages.mysql-haskell
- haskellPackages.network
- haskellPackages.network-transport-tcp
- haskellPackages.network-wait
- haskellPackages.openssl-streams
- haskellPackages.polysemy-webserver
- haskellPackages.port-utils
- haskellPackages.servant-auth-client
- haskellPackages.servant-client
- haskellPackages.servant-hmac-auth
- haskellPackages.servant-prometheus
- haskellPackages.snap
- haskellPackages.streaming-commons
- haskellPackages.sydtest-servant
- haskellPackages.sydtest-wai
- haskellPackages.sydtest-yesod
- haskellPackages.wai-token-bucket-ratelimiter
- haskellPackages.webex-teams-api
- haskellPackages.webex-teams-pipes
- haskellPackages.ws-chans
- haskellPackages.yesod-core
- haskellPackages.zeromq4-haskell

---

Error logs: `aarch64-darwin`

haskellPackages.om-socket
<pre>[Info] Starting thread (tid, name): (ThreadId 13,&quot;server accept loop&quot;) @(om-fork-0.7.1.13-48Yv6iPdPSaBMU7IlXC9ZM:OM.Fork src/OM/Fork.hs:196:7)
client/server [✘]
make sure the examples compile [✔]

Failures:

  test/test.hs:59:5:
  1) client/server
       uncaught exception: IOException of type NoSuchThing
       Network.Socket.connect: &lt;socket: 6&gt;: does not exist (Connection refused)

  To rerun use: --match &quot;/client/server/&quot; --seed 438533685

Randomized with seed 438533685

Finished in 0.0031 seconds
3 examples, 1 failure
Test suite test: FAIL
Test suite logged to: dist/test/om-socket-1.0.0.5-test.log
0 of 1 test suites (0 of 1 test cases) passed.</pre>

haskellPackages.wai-app-file-cgi
<pre>         error, called at test/ClassicSpec.hs:111:22 in wai-app-file-cgi-3.1.12-GNui6fDwIW0D2euhPrT2FF-spec:ClassicSpec

  To rerun use: --match &quot;/fileApp/returns 304 if not changed/&quot; --seed 277728924

  test/ClassicSpec.hs:111:22:
  6) fileApp can handle partial request
       uncaught exception: ErrorCall
       Connection error
       CallStack (from HasCallStack):
         error, called at test/ClassicSpec.hs:111:22 in wai-app-file-cgi-3.1.12-GNui6fDwIW0D2euhPrT2FF-spec:ClassicSpec

  To rerun use: --match &quot;/fileApp/can handle partial request/&quot; --seed 277728924

Randomized with seed 277728924

Finished in 0.5135 seconds
14 examples, 6 failures
Test suite spec: FAIL
Test suite logged to: dist/test/wai-app-file-cgi-3.1.12-spec.log
0 of 1 test suites (0 of 1 test cases) passed.</pre>

haskellPackages.wai-make-assets
<pre>  2) Network.Wai.MakeAssets.serverClient runs &#x27;make&#x27; in &#x27;client/&#x27; before answering requests
       uncaught exception: IOException of type PermissionDenied
       Network.SendFile.MacOS.sendloopHeader: permission denied (Operation not permitted)

  To rerun use: --match &quot;/Network.Wai.MakeAssets/serverClient/runs &#x27;make&#x27; in &#x27;client/&#x27; before answering requests/&quot; --seed 509676487

  test/Network/Wai/MakeAssetsSpec.hs:47:7:
  3) Network.Wai.MakeAssets.serverClient allows to configure the name of the &#x27;client/&#x27; directory
       uncaught exception: IOException of type PermissionDenied
       Network.SendFile.MacOS.sendloopHeader: permission denied (Operation not permitted)

  To rerun use: --match &quot;/Network.Wai.MakeAssets/serverClient/allows to configure the name of the &#x27;client/&#x27; directory/&quot; --seed 509676487

Randomized with seed 509676487

Finished in 1.0876 seconds
7 examples, 3 failures
Test suite spec: FAIL
Test suite logged to: dist/test/wai-make-assets-0.3-spec.log
0 of 1 test suites (0 of 1 test cases) passed.</pre>

---

All the failures seem sandbox related to me - Can we disable the relevant tests?
