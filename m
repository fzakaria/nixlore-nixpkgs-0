From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: fix a lot of failures with Darwin sandbox
Date: Tue, 05 May 2026 16:05:23 +0000
Message-ID: <513476.c4380970449@nixpkgs.nixlore.dev>
In-Reply-To: <513476@nixpkgs.nixlore.dev>
References: <513476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513476#issuecomment-4380970449
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513476`
Commit: `da5675c153cff4be4e1acf91f71197a8939a70e5`

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- haskellPackages.ihaskell-dataframe
- haskellPackages.ihaskell-dataframe.doc
- haskellPackages.om-legion
- haskellPackages.om-legion.doc
- haskellPackages.sydtest-yesod
- haskellPackages.sydtest-yesod.doc

  :white_check_mark: 106 packages built:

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
- haskellPackages.katip-wai
- haskellPackages.katip-wai.doc
- haskellPackages.keter
- haskellPackages.keter.doc
- haskellPackages.mighttpd2
- haskellPackages.mighttpd2.bin
- haskellPackages.mighttpd2.data
- haskellPackages.mighttpd2.doc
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
- haskellPackages.polysemy-webserver
- haskellPackages.polysemy-webserver.doc
- haskellPackages.port-utils
- haskellPackages.port-utils.doc
- haskellPackages.servant-hmac-auth
- haskellPackages.servant-hmac-auth.doc
- haskellPackages.servant-prometheus
- haskellPackages.servant-prometheus.doc
- haskellPackages.sydtest-mongo
- haskellPackages.sydtest-mongo.doc
- haskellPackages.sydtest-servant
- haskellPackages.sydtest-servant.doc
- haskellPackages.sydtest-wai
- haskellPackages.sydtest-wai.doc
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
- haskellPackages.zeromq4-haskell
- haskellPackages.zeromq4-haskell.doc
- haskellPackages.zeromq4-simple
- haskellPackages.zeromq4-simple.doc
- haskellPackages.zre
- haskellPackages.zre.doc
- ihaskell

---

Error logs: `aarch64-darwin`

haskellPackages.sydtest-yesod
<pre>    ✓ responds 200 OK to POST HomeR                                      259.72 ms
    ✓ is able to add a raw post body                                     259.30 ms
    ✓ responds 200 OK to POST HomeR using the request builder            256.31 ms

Failures:

    test/Test/Syd/YesodSpec.hs:62
  ✗ 1 Test.Syd.YesodSpec.Local.is able to add a post param
      Timeout!

  Examples:                     28
  Passed:                       27
  Failed:                       1
  Sum of test runtimes:        67.16 seconds
  Test suite took:             60.00 seconds

Test suite sydtest-yesod-test: FAIL
Test suite logged to: dist/test/sydtest-yesod-0.3.1.0-sydtest-yesod-test.log
1 of 2 test suites (1 of 2 test cases) passed.</pre>
