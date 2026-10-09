From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yayamlls: init at 0.3.2
Date: Fri, 09 Oct 2026 23:44:23 +0000
Message-ID: <568674.c6091180140@nixpkgs.nixlore.dev>
In-Reply-To: <568674@nixpkgs.nixlore.dev>
References: <568674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568674#issuecomment-6091180140
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on darwin:

```
  yayamlls> ok    github.com/home-operations/yayamlls/internal/render     0.926s
  yayamlls> --- FAIL: TestFlate_RenderKustomization_ScopesByName (0.00s)
  yayamlls>     flate_test.go:122: render: flate: helmchart: tmp dir: mkdir /homeless-shelter: operation not permitted
  yayamlls> --- FAIL: TestFlate_RelativePathAnchoredAtWorkspaceRoot (0.00s)
  yayamlls>     flate_test.go:145: render: flate: helmchart: tmp dir: mkdir /homeless-shelter: operation not permitted
  yayamlls> --- FAIL: TestFlate_UnmatchedNameErrors (0.00s)
  yayamlls>     flate_test.go:172: expected unmatched-name error, got flate: helmchart: tmp dir: mkdir /homeless-shelter: operation not permitted
  yayamlls> --- FAIL: TestFlate_TreeCacheInvalidatedOnFileChange (0.00s)
  yayamlls>     flate_test.go:185: first render: flate: helmchart: tmp dir: mkdir /homeless-shelter: operation not permitted
  yayamlls> --- FAIL: TestFlate_EventModeInvalidatesByGenerationOnly (0.00s)
  yayamlls>     flate_test.go:224: first render: flate: helmchart: tmp dir: mkdir /homeless-shelter: operation not permitted
  yayamlls> --- FAIL: TestFlate_TimeoutNegativeCachedUntilInvalidated (0.00s)
  yayamlls>     flate_test.go:292: render after invalidation: flate: helmchart: tmp dir: mkdir /homeless-shelter: operation not permitted
  yayamlls> --- FAIL: TestFlate_CancelledRenderNotCached (0.00s)
  yayamlls>     flate_test.go:313: render after cancellation: flate: helmchart: tmp dir: mkdir /homeless-shelter: operation not permitted
  yayamlls> FAIL
  yayamlls> FAIL  github.com/home-operations/yayamlls/internal/render/flate       0.148s
  yayamlls> FAIL
  error: Cannot build '/nix/store/wxgp5yn0ywkj4my4ldkabjk5y1d9h998-yayamlls-0.3.2.drv'.
```
