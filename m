From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.daft: 0.7.21 -> 0.7.23
Date: Fri, 07 Aug 2026 20:20:42 +0000
Message-ID: <550226.c5221638729@nixpkgs.nixlore.dev>
In-Reply-To: <550226@nixpkgs.nixlore.dev>
References: <550226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550226#issuecomment-5221638729
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550226`
Commit: `7b9c5ed5510def59204f59f0ba62cd72849044d8`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.daft
- python314Packages.daft
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.daft
- python314Packages.daft
- tests.config-nix-unit

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tests.config-nix-unit

---

tests.config-nix-unit
<pre>copying path &#x27;/nix/store/c5p09ygrnyxkaih05v2j041fshgbi92w-config-nix-unit.nix&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/57c9g2k2snkscmi64k5jbrw714zksf3j-difftastic-0.69.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/cp4za6cjf2i134000bzylcrizjbqnq3x-nix-util-2.35.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/c489gd6gzyf2mhai6s9b6r9hwh5qg1ql-nix-store-2.35.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/blfxy493ii3526i2mg22vq73g8icmzia-nix-fetchers-2.35.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/qnn96w0cqwl6ysir7yh81kgdlj9p8xyw-nix-main-2.35.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/66sr40xhk3yslvppb55i5kw0w92jihsj-nix-expr-2.35.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/siqj9gxgx83lg1k6zq2dcgpzzgf9zkbq-nix-flake-2.35.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/bia0zvyn64gj1l5v4rml85zg7fdlkxmx-nix-cmd-2.35.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/4549ra4xahi2x43l9z3glgswcm9xa9aq-nix-unit-2.35.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
error: filesystem error: in posix_stat: failed to determine attributes for the specified path: Operation not permitted [&quot;/nix/var/nix/profiles/per-user/root/channels&quot;]</pre>
