From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cunit: enable strictDeps, enable structuredAttrs
Date: Fri, 14 Aug 2026 13:06:59 +0000
Message-ID: <551853.c5293635154@nixpkgs.nixlore.dev>
In-Reply-To: <551853@nixpkgs.nixlore.dev>
References: <551853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551853#issuecomment-5293635154
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
# Before
$ nix store make-content-addressed /nix/store/wgk34cgz47n1byag0rixwl7gj7z61j7f-CUnit-2.1-3
rewrote '/nix/store/wgk34cgz47n1byag0rixwl7gj7z61j7f-CUnit-2.1-3' to '/nix/store/h4dqnxyskfnkpm433zv6vrning18xj9q-CUnit-2.1-3'
# After
$ nix store make-content-addressed /nix/store/q7m228qla5l0w1bqwg1y2cm1fcw8mh9s-CUnit-2.1-3
rewrote '/nix/store/q7m228qla5l0w1bqwg1y2cm1fcw8mh9s-CUnit-2.1-3' to '/nix/store/h4dqnxyskfnkpm433zv6vrning18xj9q-CUnit-2.1-3'
```
