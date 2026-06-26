From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "[Backport staging-nixos-26.05] cargo-auditable: 0.7.2 -> 0.7.5"
Date: Fri, 26 Jun 2026 20:10:26 +0000
Message-ID: <535792.c4813082182@nixpkgs.nixlore.dev>
In-Reply-To: <535792@nixpkgs.nixlore.dev>
References: <535792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535792#issuecomment-4813082182
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll need to bypass the queue to merge this. Should be fine for the `staging-nixos-26.05` -> `release-26.05` PR, because this PR reverts a commit already present in the `staging-nixos-26.05` -> `release-26.05` PR.

```
- Attribute `pkgs.cargo-auditable` previously evaluated with `__structuredAttrs = true`, but now evaluates with `__structuredAttrs = false`.
  Please re-enable `__structuredAttrs = true;` in pkgs/by-name/ca/cargo-auditable/package.nix.
 (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-167)
```
