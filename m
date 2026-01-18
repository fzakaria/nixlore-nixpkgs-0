From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcp-deadmansnitch: init at 1.0.1
Date: Sun, 18 Jan 2026 05:46:28 +0000
Message-ID: <480749.c3764945127@nixpkgs.nixlore.dev>
In-Reply-To: <480749@nixpkgs.nixlore.dev>
References: <480749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480749#issuecomment-3764945127
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: Cannot build '/nix/store/abx2y6dlfy9v1c0zk759i3snr8v2fyy5-thrift-0.22.0.drv'.
       Reason: builder failed with exit code 8.
       Output paths:
         /nix/store/yishbkj7rx9man35fqanx8wb3x5f7jh2-thrift-0.22.0
       Last 25 log lines:
       >   File "/nix/build/nix-24086-446912606/source/lib/py/test/thrift_TNonblockingServer.py", line 74, in get_message
       >     raise e
       >   File "/nix/build/nix-24086-446912606/source/lib/py/test/thrift_TNonblockingServer.py", line 71, in get_message
       >     msg = self.msg
       >           ^^^^^^^^
       > AttributeError: 'Client' object has no attribute 'msg'
       >
       > ----------------------------------------------------------------------
       > Ran 1 test in 10.010s
       >
       > FAILED (errors=1)
       > -------start server ------
       >
       >
       >       Start 54: python_test_generate
       > 43/43 Test #54: python_test_generate .............   Passed    2.04 sec
       >
       > 95% tests passed, 2 tests failed out of 43
       >
       > Total Test time (real) =  49.04 sec
       >
       > The following tests FAILED:
       >          37 - processor_test (Failed)
       >    53 - PythonThriftTNonblockingServer (Failed)
       > Errors while running CTest
       For full logs, run:
         nix log /nix/store/abx2y6dlfy9v1c0zk759i3snr8v2fyy5-thrift-0.22.0.drv
```

https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/21102935628/job/60689644318#step:6:19938
