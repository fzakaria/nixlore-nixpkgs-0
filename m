From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wget: split man & info outputs
Date: Sun, 08 Feb 2026 23:18:36 +0000
Message-ID: <488315.c3868544598@nixpkgs.nixlore.dev>
In-Reply-To: <488315@nixpkgs.nixlore.dev>
References: <488315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488315#issuecomment-3868544598
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unable to check:
> 
> ```
> error: Cannot build '/nix/store/0pkcgvd5l9lnfai1bm6kfhg2z6b3j6x6-wget-1.25.0.drv'.
>        Reason: builder failed with exit code 2.
>        Output paths:
>          /nix/store/37sn7p89akzqwv81h2fa84xybpq6m34k-wget-1.25.0
>          /nix/store/pznsg8pb2mdvzqf9c1gh6v3sf8s7w739-wget-1.25.0-info
>          /nix/store/vs44yml630830n6kw8v3lnl8iviadxs4-wget-1.25.0-man
>        Last 25 log lines:
>        > ============================================================================
>        > Testsuite summary for wget 1.25.0
>        > ============================================================================
>        > # TOTAL: 88
>        > # PASS:  72
>        > # SKIP:  10
>        > # XFAIL: 0
>        > # FAIL:  6
>        > # XPASS: 0
>        > # ERROR: 0
>        > ============================================================================
>        > See tests/test-suite.log for debugging.
>        > Some test(s) failed.  Please report this to bug-wget@gnu.org,
>        > together with the test-suite.log file (gzipped) and your system
>        > information.  Thanks.
>        > ============================================================================
>        > make[4]: *** [Makefile:2556: test-suite.log] Error 1
>        > make[4]: Leaving directory '/build/wget-1.25.0/tests'
>        > make[3]: *** [Makefile:2691: check-TESTS] Error 2
>        > make[3]: Leaving directory '/build/wget-1.25.0/tests'
>        > make[2]: *** [Makefile:2763: check-am] Error 2
>        > make[2]: Leaving directory '/build/wget-1.25.0/tests'
>        > make[1]: *** [Makefile:2191: check-recursive] Error 1
>        > make[1]: Leaving directory '/build/wget-1.25.0'
>        > make: *** [Makefile:2490: check] Error 2
>        For full logs, run:
>          nix log /nix/store/0pkcgvd5l9lnfai1bm6kfhg2z6b3j6x6-wget-1.25.0.drv
> ```
> 
> Probably due to the `hardened` profile.

I'm getting this build failure on master now, not using hardened profile either. #488504 ?
