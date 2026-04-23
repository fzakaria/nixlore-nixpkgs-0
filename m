From: "Ai-Ya-Ya" <Ai-Ya-Ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.duckdb-ffi: include duckdb C++ library
Date: Thu, 23 Apr 2026 17:12:46 +0000
Message-ID: <506489.c4306346527@nixpkgs.nixlore.dev>
In-Reply-To: <506489@nixpkgs.nixlore.dev>
References: <506489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506489#issuecomment-4306346527
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review-gha` non-determinstically fails a unit test about threading: 

```
>   Threading Information
2026-04-22T12:43:58.8198870Z        >     execute_tasks drives pending query to completion:                  FAIL
2026-04-22T12:43:58.8199290Z        >       test/ThreadingTest.hs:47:
2026-04-22T12:43:58.8199610Z        >       expected: 0
2026-04-22T12:43:58.8200010Z        >        but got: 1
2026-04-22T12:43:58.8200590Z        >       Use -p '!/bind every supported value type/&&/execute_tasks drives pending query to completion/' to rerun this test only.
2026-04-22T12:43:58.8201270Z        >     task state executes batches and finishes on request:               OK
```

I never get this error on x86_64-linux, which is my native system. So I cannot reproduce.
