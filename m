From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [26.05] opencloud: 7.2.0 -> 7.2.3, opencloud.web: 7.2.0 -> 7.1.4
Date: Mon, 17 Aug 2026 18:04:18 +0000
Message-ID: <553618.c5318441271@nixpkgs.nixlore.dev>
In-Reply-To: <553618@nixpkgs.nixlore.dev>
References: <553618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553618#issuecomment-5318441271
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  opencloud> Running phase: checkPhase
  opencloud> ok   github.com/opencloud-eu/opencloud/internal/testenv      0.469s
  opencloud> ok   github.com/opencloud-eu/opencloud/opencloud/pkg/backup  1.853s
  opencloud> ok   github.com/opencloud-eu/opencloud/opencloud/pkg/revisions       2.772s
  opencloud> ?    github.com/opencloud-eu/opencloud/pkg/ast/test  [no test files]
  opencloud> ok   github.com/opencloud-eu/opencloud/pkg/config    1.630s
  opencloud> ok   github.com/opencloud-eu/opencloud/pkg/config/envdecode  0.388s
  opencloud> ok   github.com/opencloud-eu/opencloud/pkg/conversions       0.441s
  opencloud> ok   github.com/opencloud-eu/opencloud/pkg/crypto    2.425s
  opencloud> ok   github.com/opencloud-eu/opencloud/pkg/handlers  1.204s
  opencloud> ok   github.com/opencloud-eu/opencloud/pkg/kql       0.517s
  opencloud> ok   github.com/opencloud-eu/opencloud/pkg/l10n      1.149s
  opencloud> ok   github.com/opencloud-eu/opencloud/pkg/ldap      1.501s
  opencloud> ok   github.com/opencloud-eu/opencloud/pkg/log       1.239s
  opencloud> ok   github.com/opencloud-eu/opencloud/pkg/markdown  0.808s
  opencloud> ok   github.com/opencloud-eu/opencloud/pkg/oidc      1.350s
  opencloud> ok   github.com/opencloud-eu/opencloud/pkg/runner    47.397s
  opencloud> ok   github.com/opencloud-eu/opencloud/pkg/structs   0.320s
  opencloud> ok   github.com/opencloud-eu/opencloud/pkg/sync      0.793s
  opencloud> ok   github.com/opencloud-eu/opencloud/pkg/version   0.436s
  opencloud> ok   github.com/opencloud-eu/opencloud/pkg/x/io/fsx  0.455s
  opencloud> ok   github.com/opencloud-eu/opencloud/pkg/x/path/filepathx  0.357s
  opencloud> Running Suite: Service Suite - /nix/build/nix-15702-3515839980/source/services/activitylog/pkg/service
  opencloud> ======================================================================================================
  opencloud> Random Seed: 1786986715
  opencloud> 
  opencloud> Will run 5 of 5 specs
  opencloud> ------------------------------
  opencloud> • [PANICKED] [0.005 seconds]
  opencloud> ActivitylogService [JustBeforeEach] with a noop debouncer AddActivity simple should match the expected activities
  opencloud>   [JustBeforeEach] /nix/build/nix-15702-3515839980/source/services/activitylog/pkg/service/service_test.go:73
  opencloud>   [It] /nix/build/nix-15702-3515839980/source/services/activitylog/pkg/service/service_test.go:160
  opencloud> 
  opencloud>   [PANICKED] Test Panicked
  opencloud>   In [JustBeforeEach] at: /nix/store/ddqa7w3vfdz47d2yiv0xz4rsylj0f653-go-1.26.5/share/go/src/runtime/panic.go:336 @ 08/17/26 17:11:56.615
  opencloud> 
  opencloud>   runtime error: invalid memory address or nil pointer dereference
  opencloud> 
  opencloud>   Full Stack Trace
  opencloud>     github.com/opencloud-eu/opencloud/services/activitylog/pkg/service.init.func5.1()
  opencloud>      /nix/build/nix-15702-3515839980/source/services/activitylog/pkg/service/service_test.go:84 +0x15d
  opencloud> ------------------------------
  opencloud> • [PANICKED] [0.001 seconds]
  opencloud> ActivitylogService [JustBeforeEach] with a noop debouncer AddActivity two activities on same resource should match the expected activities
  opencloud>   [JustBeforeEach] /nix/build/nix-15702-3515839980/source/services/activitylog/pkg/service/service_test.go:73
  opencloud>   [It] /nix/build/nix-15702-3515839980/source/services/activitylog/pkg/service/service_test.go:160
  opencloud> 
  opencloud>   [PANICKED] Test Panicked
  opencloud>   In [JustBeforeEach] at: /nix/store/ddqa7w3vfdz47d2yiv0xz4rsylj0f653-go-1.26.5/share/go/src/runtime/panic.go:336 @ 08/17/26 17:11:56.619
  opencloud> 
  opencloud>   runtime error: invalid memory address or nil pointer dereference
  opencloud> 
  opencloud>   Full Stack Trace
  opencloud>     github.com/opencloud-eu/opencloud/services/activitylog/pkg/service.init.func5.1()
  opencloud>      /nix/build/nix-15702-3515839980/source/services/activitylog/pkg/service/service_test.go:84 +0x15d
  opencloud> ------------------------------
  opencloud> • [PANICKED] [0.001 seconds]
  opencloud> ActivitylogService [JustBeforeEach] with a debouncing debouncer addActivity debounces activities
  opencloud>   [JustBeforeEach] /nix/build/nix-15702-3515839980/source/services/activitylog/pkg/service/service_test.go:73
  opencloud>   [It] /nix/build/nix-15702-3515839980/source/services/activitylog/pkg/service/service_test.go:192
  opencloud> 
  opencloud>   [PANICKED] Test Panicked
  opencloud>   In [JustBeforeEach] at: /nix/store/ddqa7w3vfdz47d2yiv0xz4rsylj0f653-go-1.26.5/share/go/src/runtime/panic.go:336 @ 08/17/26 17:11:56.62
  opencloud> 
  opencloud>   runtime error: invalid memory address or nil pointer dereference
  opencloud> 
  opencloud>   Full Stack Trace
  opencloud>     github.com/opencloud-eu/opencloud/services/activitylog/pkg/service.init.func5.1()
  opencloud>      /nix/build/nix-15702-3515839980/source/services/activitylog/pkg/service/service_test.go:84 +0x15d
  opencloud> ------------------------------
  opencloud> • [PANICKED] [0.001 seconds]
  opencloud> ActivitylogService [JustBeforeEach] with a debouncing debouncer addActivity adheres to the MaxActivities setting
  opencloud>   [JustBeforeEach] /nix/build/nix-15702-3515839980/source/services/activitylog/pkg/service/service_test.go:73
  opencloud>   [It] /nix/build/nix-15702-3515839980/source/services/activitylog/pkg/service/service_test.go:206
  opencloud> 
  opencloud>   [PANICKED] Test Panicked
  opencloud>   In [JustBeforeEach] at: /nix/store/ddqa7w3vfdz47d2yiv0xz4rsylj0f653-go-1.26.5/share/go/src/runtime/panic.go:336 @ 08/17/26 17:11:56.621
  opencloud> 
  opencloud>   runtime error: invalid memory address or nil pointer dereference
  opencloud> 
  opencloud>   Full Stack Trace
  opencloud>     github.com/opencloud-eu/opencloud/services/activitylog/pkg/service.init.func5.1()
  opencloud>      /nix/build/nix-15702-3515839980/source/services/activitylog/pkg/service/service_test.go:84 +0x15d
  opencloud> ------------------------------
  opencloud> • [PANICKED] [0.000 seconds]
  opencloud> ActivitylogService [JustBeforeEach] with a debouncing debouncer Activities combines multiple batches
  opencloud>   [JustBeforeEach] /nix/build/nix-15702-3515839980/source/services/activitylog/pkg/service/service_test.go:73
  opencloud>   [It] /nix/build/nix-15702-3515839980/source/services/activitylog/pkg/service/service_test.go:239
  opencloud> 
  opencloud>   [PANICKED] Test Panicked
  opencloud>   In [JustBeforeEach] at: /nix/store/ddqa7w3vfdz47d2yiv0xz4rsylj0f653-go-1.26.5/share/go/src/runtime/panic.go:336 @ 08/17/26 17:11:56.622
  opencloud> 
  opencloud>   runtime error: invalid memory address or nil pointer dereference
  opencloud> 
  opencloud>   Full Stack Trace
  opencloud>     github.com/opencloud-eu/opencloud/services/activitylog/pkg/service.init.func5.1()
  opencloud>      /nix/build/nix-15702-3515839980/source/services/activitylog/pkg/service/service_test.go:84 +0x15d
  opencloud> ------------------------------
  opencloud> 
  opencloud> Summarizing 5 Failures:
  opencloud>   [PANICKED!] ActivitylogService [JustBeforeEach] with a noop debouncer AddActivity simple should match the expected activities
  opencloud>   /nix/store/ddqa7w3vfdz47d2yiv0xz4rsylj0f653-go-1.26.5/share/go/src/runtime/panic.go:336
  opencloud>   [PANICKED!] ActivitylogService [JustBeforeEach] with a noop debouncer AddActivity two activities on same resource should match the expected activities
  opencloud>   /nix/store/ddqa7w3vfdz47d2yiv0xz4rsylj0f653-go-1.26.5/share/go/src/runtime/panic.go:336
  opencloud>   [PANICKED!] ActivitylogService [JustBeforeEach] with a debouncing debouncer addActivity debounces activities
  opencloud>   /nix/store/ddqa7w3vfdz47d2yiv0xz4rsylj0f653-go-1.26.5/share/go/src/runtime/panic.go:336
  opencloud>   [PANICKED!] ActivitylogService [JustBeforeEach] with a debouncing debouncer addActivity adheres to the MaxActivities setting
  opencloud>   /nix/store/ddqa7w3vfdz47d2yiv0xz4rsylj0f653-go-1.26.5/share/go/src/runtime/panic.go:336
  opencloud>   [PANICKED!] ActivitylogService [JustBeforeEach] with a debouncing debouncer Activities combines multiple batches
  opencloud>   /nix/store/ddqa7w3vfdz47d2yiv0xz4rsylj0f653-go-1.26.5/share/go/src/runtime/panic.go:336
  opencloud> 
  opencloud> Ran 5 of 5 Specs in 1.034 seconds
  opencloud> FAIL! -- 0 Passed | 5 Failed | 0 Pending | 0 Skipped
  opencloud> --- FAIL: TestService (1.04s)
  opencloud> FAIL
  opencloud> FAIL github.com/opencloud-eu/opencloud/services/activitylog/pkg/service      3.168s
  opencloud> FAIL
  error: Cannot build '/nix/store/3jn81vnn6f9iw9302kxfb1zjxb3y85pn-opencloud-7.2.3.drv'.
```
