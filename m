From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] asciidoctor-with-extensions: add 'prawn-gmagick' gem for WebP support
Date: Fri, 22 May 2026 19:20:02 +0000
Message-ID: <522397.c4522062010@nixpkgs.nixlore.dev>
In-Reply-To: <522397@nixpkgs.nixlore.dev>
References: <522397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522397#issuecomment-4522062010
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full checkPhase logs for x86_64-linux:
```
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
check flags: -j6 SHELL=/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash CXXFLAGS_NO_WARNINGS=-Wno-deprecated-declarations NODEKTEC=1 NOGITHUB=1 NOHIDES=1 NOPCSC=1 NOVATEK=1 SYSPREFIX=/ SYSROOT=/nix/store/zk1xcl3y5da1m1wki301mlymwch66fiz-tsduck-3.40-4165 VERBOSE=y test
\
TSPLUGINS_PATH=/build/source/bin/release-x86_64-localhost LD_LIBRARY_PATH=/build/source/bin/release-x86_64-localhost \
TS_CURL_RETRY="RETRY=5,INTERVAL=100,HOST=tsduck.io" \
/build/source/bin/release-x86_64-localhost/utest

*** MemoryPluginTest::All, incorrect value, utestMemoryPlugin.cpp, line 209
expected: 3 ("REF_PACKETS_COUNT")
actual:   0 ("output_packets.size()")

*** MessageQueueTest::Queue, assertion failure, utestMessageQueue.cpp, line 145
condition: thread.start()

*** ThreadTest::DeleteWhenTerminated, assertion failure, utestThread.cpp, line 190
condition: thread->start()

*** ThreadTest::MutexTimeout, assertion failure, utestThread.cpp, line 258
condition: thread.start()

*** ThreadTest::Termination, assertion failure, utestThread.cpp, line 141
condition: thread.start()

*** TSProcessorTest::Processing, incorrect value, utestTSProcessor.cpp, line 230
expected: 5 ("5")
actual:   1 ("handler1.logs.size()")

*** FAILURES (6 tests FAILED, 645 passed, 6 assertions FAILED, 31820 passed)

make[2]: *** [Makefile:45: test-shared] Error 1
make[1]: *** [Makefile:42: test] Error 2
make: *** [Makefile:29: test] Error 2
```
