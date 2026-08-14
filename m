From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patchelfUnstable: enable strictDeps, enable structuredAttrs, modernize
Date: Fri, 14 Aug 2026 13:01:41 +0000
Message-ID: <551840.c5293585620@nixpkgs.nixlore.dev>
In-Reply-To: <551840@nixpkgs.nixlore.dev>
References: <551840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551840#issuecomment-5293585620
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does `nix store make-content-addressed` give the same output before and after (this is more about `strictDeps` than `__structuredAttrs`)?

```
# After
$ nix store make-content-addressed /nix/store/cni3yv4dpk9c0k5a9zsr8z1d1vz40b37-patchelf-0.18.0-unstable-2025-08-13
rewrote '/nix/store/cni3yv4dpk9c0k5a9zsr8z1d1vz40b37-patchelf-0.18.0-unstable-2025-08-13' to '/nix/store/ngmkhbysrg0w9d3qps7m0hxjl0nqn1sp-patchelf-0.18.0-unstable-2025-08-13'
# Before
$ nix store make-content-addressed /nix/store/fvr18kl4fwjxhw7lclkjdqv8rpkzifjj-patchelf-0.18.0-unstable-2025-08-13
rewrote '/nix/store/fvr18kl4fwjxhw7lclkjdqv8rpkzifjj-patchelf-0.18.0-unstable-2025-08-13' to '/nix/store/ngmkhbysrg0w9d3qps7m0hxjl0nqn1sp-patchelf-0.18.0-unstable-2025-08-13'
```
