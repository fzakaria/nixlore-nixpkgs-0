From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] angr-management: 9.2.154 -> 10.0.4
Date: Fri, 02 Oct 2026 02:06:02 +0000
Message-ID: <554851.c5944256425@nixpkgs.nixlore.dev>
In-Reply-To: <554851@nixpkgs.nixlore.dev>
References: <554851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554851#issuecomment-5944256425
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       > SKIPPED [4] tests/test_to_interpreter.py:42: requires Python 3.13+
       > SKIPPED [4] tests/test_to_interpreter.py:48: requires Python 3.13+
       > FAILED tests/streams/test_tls.py::test_tls_connectable[asyncio] - ValueError('server_hostname can only be specified in client mode') [single exception in ExceptionGroup]
       > FAILED tests/streams/test_tls.py::test_tls_connectable[asyncio+uvloop] - ValueError('server_hostname can only be specified in client mode') [single exception in ExceptionGroup]
       > FAILED tests/streams/test_tls.py::test_tls_connectable[asyncio+eager] - ValueError('server_hostname can only be specified in client mode') [single exception in ExceptionGroup]
       > FAILED tests/streams/test_tls.py::test_tls_connectable[trio] - ValueError('server_hostname can only be specified in client mode') [single exception in ExceptionGroup]
       > FAILED tests/test_from_thread.py::TestRunAsyncFromThread::test_sniffio[asyncio+eager] - ExceptionGroup: multiple unraisable exception warnings (6 sub-exceptions)
       > ERROR tests/test_from_thread.py::TestRunAsyncFromThread::test_run_async_closed_event_loop[asyncio+eager] - ExceptionGroup: multiple unraisable exception warnings (2 sub-exceptions)
       > ======= 5 failed, 2595 passed, 102 skipped, 5 xfailed, 1 error in 10.72s =======
       For full logs, run:
         nix log /nix/store/h595cdhgvy8s9ajn3b4xrpxrwy8isylm-python3.12-anyio-4.14.2.drv
```

I assume this is just me
