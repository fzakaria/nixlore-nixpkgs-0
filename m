From: "me-it-is" <me-it-is@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: inkscape
Date: Sun, 03 May 2026 20:47:36 +0000
Message-ID: <516192.c4367139874@nixpkgs.nixlore.dev>
In-Reply-To: <516192@nixpkgs.nixlore.dev>
References: <516192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516192#issuecomment-4367139874
X-GitHub-Login: me-it-is
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now im consistently getting this error
```
share/extensions/nicechart.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/ig7qmkqvi1mjzf2zzcqlwcgwj2j10xks-python3->
...skipping...
/build/inkscape-1.4.3_2025-12-25_0d15f75042/src/async/operation-stream.h:84:30: warning: implicit capture of 'this' via '[=]' is deprecated in C++2>
   84 |             .on_complete   = [=](R result) { emit(Msg::OperationResult<R> {result = std::move(result)}); },
      |                              ^
/build/inkscape-1.4.3_2025-12-25_0d15f75042/src/async/operation-stream.h:84:30: note: add explicit 'this' or '*this' capture
/build/inkscape-1.4.3_2025-12-25_0d15f75042/src/async/operation-stream.h: In lambda function:
/build/inkscape-1.4.3_2025-12-25_0d15f75042/src/async/operation-stream.h:85:30: warning: implicit capture of 'this' via '[=]' is deprecated in C++2>
   85 |             .on_cancelled  = [=]() { emit(Msg::OperationCancelled {}); },
      |                              ^
/build/inkscape-1.4.3_2025-12-25_0d15f75042/src/async/operation-stream.h:85:30: note: add explicit 'this' or '*this' capture
/build/inkscape-1.4.3_2025-12-25_0d15f75042/src/async/operation-stream.h: In lambda function:
/build/inkscape-1.4.3_2025-12-25_0d15f75042/src/async/operation-stream.h:86:30: warning: implicit capture of 'this' via '[=]' is deprecated in C++2>
   86 |             .on_exception  = [=](std::exception_ptr ex) { emit(Msg::OperationException {ex}); },
      |                              ^
/build/inkscape-1.4.3_2025-12-25_0d15f75042/src/async/operation-stream.h:86:30: note: add explicit 'this' or '*this' capture
/build/inkscape-1.4.3_2025-12-25_0d15f75042/src/async/operation-stream.h: In lambda function:
/build/inkscape-1.4.3_2025-12-25_0d15f75042/src/async/operation-stream.h:87:30: warning: implicit capture of 'this' via '[=]' is deprecated in C++2>
   87 |             .on_finished   = [=]() { emit(Msg::OperationFinished {}); },
      |                              ^
/build/inkscape-1.4.3_2025-12-25_0d15f75042/src/async/operation-stream.h:87:30: note: add explicit 'this' or '*this' capture
/build/inkscape-1.4.3_2025-12-25_0d15f75042/src/util/font-discovery.cpp: In lambda function:
/build/inkscape-1.4.3_2025-12-25_0d15f75042/src/util/font-discovery.cpp:421:49: warning: implicit capture of 'this' via '[=]' is deprecated in C++2>
  421 |         i->gio_app()->signal_shutdown().connect([=](){
      |                                                 ^
/build/inkscape-1.4.3_2025-12-25_0d15f75042/src/util/font-discovery.cpp:421:49: note: add explicit 'this' or '*this' capture
/build/inkscape-1.4.3_2025-12-25_0d15f75042/src/util/font-discovery.cpp: In lambda function:
/build/inkscape-1.4.3_2025-12-25_0d15f75042/src/util/font-discovery.cpp:426:38: warning: implicit capture of 'this' via '[=]' is deprecated in C++2>
  426 |     _connection = _loading.subscribe([=](const MessageType& msg) {
      |                                      ^
/build/inkscape-1.4.3_2025-12-25_0d15f75042/src/util/font-discovery.cpp:426:38: note: add explicit 'this' or '*this' capture
```
