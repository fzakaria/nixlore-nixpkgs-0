From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resterm: init at 0.7.0
Date: Sun, 09 Nov 2025 18:17:03 +0000
Message-ID: <460074.c3508653848@nixpkgs.nixlore.dev>
In-Reply-To: <460074@nixpkgs.nixlore.dev>
References: <460074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460074#issuecomment-3508653848
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 460074`
Commit: [`3908ef397430617ec44865e0c337e1bfcfd98891`](https://github.com/NixOS/nixpkgs/commit/3908ef397430617ec44865e0c337e1bfcfd98891) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3908ef397430617ec44865e0c337e1bfcfd98891..pull/460074/head))
Merge: [`eb231c06e30aa4a9d36dd32a417521312b5dd7da`](https://github.com/NixOS/nixpkgs/commit/eb231c06e30aa4a9d36dd32a417521312b5dd7da)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/19212332729

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-460074-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/xjasblg63f46ynll609jpyk89nx8j04m-resterm-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-460074-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/34d78qlqw4ddqy6v15y03msj8inb5mas-resterm-0.7.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-460074-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/3qswfykv5n3b5jfrx56sswpydasjqka5-resterm-0.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- resterm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- resterm

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- resterm

---

Error logs: `x86_64-darwin`

resterm
<pre>Building subPackage ./internal/theme
Building subPackage ./internal/traceutil
Building subPackage ./internal/ui
Building subPackage ./internal/ui/textarea
Building subPackage ./internal/update
Building subPackage ./internal/vars
buildPhase completed in 2 minutes 45 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/unkn0wn-root/resterm/cmd/resterm	1.315s
ok  	github.com/unkn0wn-root/resterm/internal/analysis	0.310s
ok  	github.com/unkn0wn-root/resterm/internal/config	0.366s
ok  	github.com/unkn0wn-root/resterm/internal/filesvc	0.318s
ok  	github.com/unkn0wn-root/resterm/internal/grpcclient	0.622s
ok  	github.com/unkn0wn-root/resterm/internal/history	0.366s
--- FAIL: TestExecuteCapturesTraceTimeline (0.01s)
    executor_test.go:274: expected response duration and timeline duration to match within 1ms, got diff 1.53025ms
FAIL
FAIL	github.com/unkn0wn-root/resterm/internal/httpclient	2.854s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- resterm
