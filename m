From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calico-cni-plugin: 3.32.1 -> 3.32.3
Date: Sat, 07 Nov 2026 13:37:30 +0000
Message-ID: <558178.r5812488273@nixpkgs.nixlore.dev>
In-Reply-To: <558178@nixpkgs.nixlore.dev>
References: <558178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558178#pullrequestreview-5812488273
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems like upstream has also released https://github.com/projectcalico/calico/releases/tag/v3.33.0 (before 3.32.3), but that can be updated in a separate PR.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 558178 --tests`
Commit: `0aded12b55cb66b83987711382897b784fa3caeb`

---
### `x86_64-linux`

  ✅ 8 packages built:

- calico-apiserver
- calico-app-policy
- calico-kube-controllers
- calico-cni-plugin
- calico-pod2daemon
- calico-typha
- calicoctl
- confd-calico

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
