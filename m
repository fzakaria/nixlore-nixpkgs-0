From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.36.3 -> 1.37.0
Date: Sun, 30 Aug 2026 04:03:27 +0000
Message-ID: <556989.c5466604355@nixpkgs.nixlore.dev>
In-Reply-To: <556989@nixpkgs.nixlore.dev>
References: <556989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556989#issuecomment-5466604355
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.0.0) · 963186149db4d48ae982e6ecfd867883ba0a4cc4 → e4ac98eb17f570cf6426828d91ee6e334823cd25

Expand this for a reproducible command.
```sh
npb --base 963186149db4d48ae982e6ecfd867883ba0a4cc4 --head 0130e924157450b98f3a97644a36cdca0259d2b8 --patch 0130e924157450b98f3a97644a36cdca0259d2n
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 36 packages (24 unique)
- `aks-mcp-server`
- `aptakube`
- `chart-testing`
- `gefyra`
- `gsctl`
- `holos.tests.version`
- `holos`
- `k9s.tests.version`
- `k9s`
- `kns`
- `kubecolor`
- `kubectl.tests.dns-multi-node` = `kubernetes.tests.dns-multi-node` = `kubectl-convert.tests.dns-multi-node`
- `kubectl.tests.dns-single-node` = `kubernetes.tests.dns-single-node` = `kubectl-convert.tests.dns-single-node`
- `kubectl.tests.rbac-multi-node` = `kubernetes.tests.rbac-multi-node` = `kubectl-convert.tests.rbac-multi-node`
- `kubectl.tests.rbac-single-node` = `kubernetes.tests.rbac-single-node` = `kubectl-convert.tests.rbac-single-node`
- `kubectl` = `kubectl-convert` = `kubectl.tests.kubectl` = `kubernetes.tests.kubectl` = `kubectl-convert.tests.kubectl`
- `kubernetes`
- `kubetail`
- `kubie`
- `litmusctl`
- `nuv.tests.simple`
- `nuv`
- `tfctl`
- `tubekit`

### `aarch64-linux`

✅ → ✅ · 23 packages (19 unique)
- `aks-mcp-server`
- `chart-testing`
- `gefyra`
- `gsctl`
- `holos.tests.version`
- `holos`
- `k9s.tests.version`
- `k9s`
- `kns`
- `kubecolor`
- `kubectl` = `kubectl-convert` = `kubectl.tests.kubectl` = `kubernetes.tests.kubectl` = `kubectl-convert.tests.kubectl`
- `kubernetes`
- `kubetail`
- `kubie`
- `litmusctl`
- `nuv.tests.simple`
- `nuv`
- `tfctl`
- `tubekit`

### `aarch64-darwin`

❌ → ❌ · 1 package
- `aks-mcp-server`

✅ → ✅ · 19 packages (16 unique)
- `aptakube`
- `chart-testing`
- `holos.tests.version`
- `holos`
- `k9s.tests.version`
- `k9s`
- `kns`
- `kubecolor`
- `kubectl` = `kubectl-convert` = `kubectl.tests.kubectl` = `kubectl-convert.tests.kubectl`
- `kubetail`
- `kubie`
- `litmusctl`
- `nuv.tests.simple`
- `nuv`
- `tfctl`
- `tubekit`
