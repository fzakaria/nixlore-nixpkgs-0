From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rogitproxy: init at 0-unstable-2026-11-21
Date: Thu, 19 Nov 2026 17:57:27 +0000
Message-ID: <563144.c7017473498@nixpkgs.nixlore.dev>
In-Reply-To: <563144@nixpkgs.nixlore.dev>
References: <563144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563144#issuecomment-7017473498
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[7](https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/44577315879/job/135748306556#step:6:609)
  rogitproxy> source root is source
  rogitproxy> Running phase: patchPhase
  rogitproxy> Running phase: updateAutotoolsGnuConfigScriptsPhase
  rogitproxy> Running phase: configurePhase
  rogitproxy> Running phase: buildPhase
  rogitproxy> Building subPackage .
  rogitproxy> # github.com/go-json-experiment/json
  rogitproxy> vendor/github.com/go-json-experiment/json/alias.go:618:21: undefined: json.SkipFunc
  rogitproxy> vendor/github.com/go-json-experiment/json/alias.go:957:14: undefined: json.DiscardUnknownMembers
  error: Cannot build '/nix/store/m5g85585iyhnlaapl38jcv420qxy07wk-rogitproxy-0-unstable-2026-07-28.drv'.
```

Looks like from the go 1.27 update
