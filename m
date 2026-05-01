From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: fix a lot of failures with Darwin sandbox
Date: Fri, 01 May 2026 07:45:49 +0000
Message-ID: <513476.c4358376516@nixpkgs.nixlore.dev>
In-Reply-To: <513476@nixpkgs.nixlore.dev>
References: <513476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513476#issuecomment-4358376516
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513476`
Commit: `da5675c153cff4be4e1acf91f71197a8939a70e5`

---
### `aarch64-darwin`

  :x: 54 packages failed to build:

- haskellPackages.cisco-spark-api
- haskellPackages.cisco-spark-api.doc
- haskellPackages.context-http-client
- haskellPackages.context-http-client.doc
- haskellPackages.context-wai-middleware
- haskellPackages.context-wai-middleware.doc
- haskellPackages.distributed-process-async
- haskellPackages.distributed-process-async.doc
- haskellPackages.distributed-process-client-server
- haskellPackages.distributed-process-client-server.doc
- haskellPackages.distributed-process-execution
- haskellPackages.distributed-process-execution.doc
- haskellPackages.distributed-process-extras
- haskellPackages.distributed-process-extras.doc
- haskellPackages.distributed-process-supervisor
- haskellPackages.distributed-process-supervisor.doc
- haskellPackages.ihaskell-dataframe
- haskellPackages.ihaskell-dataframe.doc
- haskellPackages.katip-wai
- haskellPackages.katip-wai.doc
- haskellPackages.keter
- haskellPackages.keter.doc
- haskellPackages.mighttpd2
- haskellPackages.mighttpd2.bin
- haskellPackages.mighttpd2.data
- haskellPackages.mighttpd2.doc
- haskellPackages.om-legion
- haskellPackages.om-legion.doc
- haskellPackages.polysemy-webserver
- haskellPackages.polysemy-webserver.doc
- haskellPackages.servant-hmac-auth
- haskellPackages.servant-hmac-auth.doc
- haskellPackages.servant-prometheus
- haskellPackages.servant-prometheus.doc
- haskellPackages.sydtest-servant
- haskellPackages.sydtest-servant.doc
- haskellPackages.sydtest-wai
- haskellPackages.sydtest-wai.doc
- haskellPackages.sydtest-yesod
- haskellPackages.sydtest-yesod.doc
- haskellPackages.wai-app-file-cgi
- haskellPackages.wai-app-file-cgi.doc
- haskellPackages.wai-make-assets
- haskellPackages.wai-make-assets.doc
- haskellPackages.wai-token-bucket-ratelimiter
- haskellPackages.wai-token-bucket-ratelimiter.doc
- haskellPackages.webex-teams-api
- haskellPackages.webex-teams-api.doc
- haskellPackages.webex-teams-conduit
- haskellPackages.webex-teams-conduit.doc
- haskellPackages.webex-teams-pipes
- haskellPackages.webex-teams-pipes.doc
- haskellPackages.ws-chans
- haskellPackages.ws-chans.doc

  :white_check_mark: 58 packages built:

- haskellPackages.hackage-cli
- haskellPackages.haskell-bee-redis
- haskellPackages.haskell-bee-redis.doc
- haskellPackages.hasqlator-mysql
- haskellPackages.hasqlator-mysql.doc
- haskellPackages.http-client-websockets
- haskellPackages.http-client-websockets.doc
- haskellPackages.http-io-streams
- haskellPackages.http-io-streams.doc
- haskellPackages.ihaskell
- haskellPackages.ihaskell-aeson
- haskellPackages.ihaskell-aeson.doc
- haskellPackages.ihaskell-basic
- haskellPackages.ihaskell-basic.doc
- haskellPackages.ihaskell-blaze
- haskellPackages.ihaskell-blaze.doc
- haskellPackages.ihaskell-diagrams
- haskellPackages.ihaskell-diagrams.doc
- haskellPackages.ihaskell-display
- haskellPackages.ihaskell-display.doc
- haskellPackages.ihaskell-hatex
- haskellPackages.ihaskell-hatex.doc
- haskellPackages.ihaskell-hvega
- haskellPackages.ihaskell-hvega.doc
- haskellPackages.ihaskell-juicypixels
- haskellPackages.ihaskell-juicypixels.doc
- haskellPackages.ihaskell-magic
- haskellPackages.ihaskell-magic.doc
- haskellPackages.ihaskell.data
- haskellPackages.ihaskell.doc
- haskellPackages.ipython-kernel
- haskellPackages.ipython-kernel.data
- haskellPackages.ipython-kernel.doc
- haskellPackages.monad-metrics-extensible
- haskellPackages.monad-metrics-extensible.doc
- haskellPackages.mysql-haskell
- haskellPackages.mysql-haskell-nem
- haskellPackages.mysql-haskell-nem.doc
- haskellPackages.mysql-haskell.doc
- haskellPackages.network-transport-tcp
- haskellPackages.network-transport-tcp.doc
- haskellPackages.network-transport-zeromq
- haskellPackages.network-transport-zeromq.doc
- haskellPackages.network-wait
- haskellPackages.network-wait.doc
- haskellPackages.om-socket
- haskellPackages.om-socket.doc
- haskellPackages.port-utils
- haskellPackages.port-utils.doc
- haskellPackages.sydtest-mongo
- haskellPackages.sydtest-mongo.doc
- haskellPackages.zeromq4-haskell
- haskellPackages.zeromq4-haskell.doc
- haskellPackages.zeromq4-simple
- haskellPackages.zeromq4-simple.doc
- haskellPackages.zre
- haskellPackages.zre.doc
- ihaskell

---

Error logs: `aarch64-darwin`

haskellPackages.distributed-process-async
<pre>                       Serializable a =&gt;
                       Async a -&gt; Process (AsyncResult a)
    |
296 | cancelWait :: (Serializable a) =&gt; Async a -&gt; Process (AsyncResult a)
    |               ^^^^^^^^^^^^^^^^

Preprocessing test suite &#x27;AsyncTests&#x27; for distributed-process-async-0.2.11...
Building test suite &#x27;AsyncTests&#x27; for distributed-process-async-0.2.11...
[1 of 1] Compiling Main
[2 of 2] Linking dist/build/AsyncTests/AsyncTests
Running phase: checkPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;checkPhase&quot;}
Running 1 test suites...
Test suite AsyncTests: RUNNING...
AsyncTests: user error (Pattern match failure in &#x27;do&#x27; block at tests/TestAsync.hs:222:3-22)

Test suite AsyncTests: FAIL
Test suite logged to:
dist/test/distributed-process-async-0.2.11-AsyncTests.log
0 of 1 test suites (0 of 1 test cases) passed.</pre>

haskellPackages.distributed-process-extras
<pre>    Enqueue/Dequeue should respect isEmpty:        OK
      +++ OK, passed 100 tests.

All 6 tests passed (0.01s)
Test suite InternalQueueTests: PASS
Test suite logged to:
dist/test/distributed-process-extras-0.3.9-InternalQueueTests.log
Test suite LoggerTests: RUNNING...
LoggerTests: user error (Pattern match failure in &#x27;do&#x27; block at tests/TestLog.hs:131:3-22)

Test suite LoggerTests: FAIL
Test suite logged to:
dist/test/distributed-process-extras-0.3.9-LoggerTests.log
Test suite TimerTests: RUNNING...
TimerTests: user error (Pattern match failure in &#x27;do&#x27; block at tests/TestTimer.hs:185:3-22)

Test suite TimerTests: FAIL
Test suite logged to:
dist/test/distributed-process-extras-0.3.9-TimerTests.log
1 of 4 test suites (1 of 4 test cases) passed.</pre>
