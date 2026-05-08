From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Fri, 08 May 2026 17:16:31 +0000
Message-ID: <461881.c4408401221@nixpkgs.nixlore.dev>
In-Reply-To: <461881@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#issuecomment-4408401221
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They are aware of the `__structredAttrs` issue. You're probably on an outdated nixpkgs-vet: [NixOS/nixpkgs-vet#214 (comment)](https://github.com/NixOS/nixpkgs-vet/pull/214#issue-4206138648) 0.3.0 should error as shown in CI.

I just rebased to master and ran `nix log /nix/store/p3splhzdpm7y5j6s2i76s19c22xgaqaw-nixpkgs-vet.drv` and all i get is:

```
- Attribute `pkgs.polymc` is a new package with `__structuredAttrs` unset or set to `false`.
  Please enable `__structuredAttrs = true;` in pkgs/by-name/po/polymc/package.nix.
 (NPV-166)
This PR introduces additional instances of discouraged patterns as listed above. Please fix them before merging.
```
