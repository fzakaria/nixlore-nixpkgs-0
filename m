From: "Nadim147c" <Nadim147c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tork: init at 0.5.0
Date: Tue, 27 Oct 2026 07:52:57 +0000
Message-ID: <540992.c6436598191@nixpkgs.nixlore.dev>
In-Reply-To: <540992@nixpkgs.nixlore.dev>
References: <540992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540992#issuecomment-6436598191
X-GitHub-Login: Nadim147c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the error for aarch darwin 

```log
  tork> --- FAIL: TestMaybeCheckHealthRunsWhenDue (0.01s)
  tork>     health_test.go:58: start torrent client: first listen: listen tcp4 :0: bind: operation not permitted
  tork> --- FAIL: TestMaybeCheckHealthSkipsWhenNotDue (0.00s)
  tork>     health_test.go:86: start torrent client: first listen: listen tcp4 :0: bind: operation not permitted
  tork> --- FAIL: TestMaybeCheckHealthRespectsDisabled (0.00s)
  tork>     health_test.go:102: start torrent client: first listen: listen tcp4 :0: bind: operation not permitted
  tork> --- FAIL: TestMaybeCheckHealthCancelsDuringWarmup (0.01s)
  tork>     health_test.go:115: start torrent client: first listen: listen tcp4 :0: bind: operation not permitted
  tork> --- FAIL: TestProbeEngine (0.00s)
  tork>     health_test.go:135: probeEngine: start torrent client: first listen: listen tcp4 :0: bind: operation not permitted
  tork> --- FAIL: TestMaybeCheckHealthStopWaitsForTheProbe (0.00s)
  tork>     health_test.go:165: start torrent client: first listen: listen tcp4 :0: bind: operation not permitted
  tork> --- FAIL: TestMaybeCheckHealthStopIsAlwaysSafeToCall (0.00s)
  tork>     health_test.go:188: start torrent client: first listen: listen tcp4 :0: bind: operation not permitted
  tork> --- FAIL: TestDownloadContinuesWithUIClosedAndSurvivesWorkerRestart (0.00s)
  tork> panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted [recovered, repanicked]
  ```
