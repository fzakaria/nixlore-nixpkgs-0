From: "Ai-Ya-Ya" <Ai-Ya-Ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.duckdb-ffi: include duckdb C++ library
Date: Sat, 04 Apr 2026 18:44:17 +0000
Message-ID: <506489.c4187565834@nixpkgs.nixlore.dev>
In-Reply-To: <506489@nixpkgs.nixlore.dev>
References: <506489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506489#issuecomment-4187565834
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg failure is due to failed download: 

```
error: Cannot build '/nix/store/s852a1irsbj2rkfdq5snx6m2fz8w614k-beam-duckdb-0.2.0.0-r2.cabal.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/n4f9ad7p3wv75yq99j0zi5xm1dbr3aj6-beam-duckdb-0.2.0.0-r2.cabal
       Last 18 log lines:
       > structuredAttrs is enabled
       >
       > trying https://hackage.haskell.org/package/beam-duckdb-0.2.0.0/revision/2.cabal
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       >   0      0   0      0   0      0      0      0                              0
       > curl: (56) chunk hex-length char not a hex digit: 0xd
       > Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (33) HTTP server does not seem to support byte ranges. Cannot resume.
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (33) HTTP server does not seem to support byte ranges. Cannot resume.
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
       >   0      0   0      0   0      0      0      0                              0
       > curl: (33) HTTP server does not seem to support byte ranges. Cannot resume.
       > error: cannot download beam-duckdb-0.2.0.0-r2.cabal from any mirror
       For full logs, run:
         nix log /nix/store/s852a1irsbj2rkfdq5snx6m2fz8w614k-beam-duckdb-0.2.0.0-r2.cabal.drv
```

I don't believe that's my fault.
