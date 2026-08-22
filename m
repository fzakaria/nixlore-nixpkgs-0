From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifupdown-ng: unstable-2025-09-12 -> 0.13.0, fix dependencies and check
Date: Sat, 22 Aug 2026 09:34:38 +0000
Message-ID: <536753.rc3835724087@nixpkgs.nixlore.dev>
In-Reply-To: <536753.patch.7504f4841890@nixpkgs.nixlore.dev>
References: <536753@nixpkgs.nixlore.dev> <536753.patch.7504f4841890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536753#discussion_r3835724087
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/if/ifupdown-ng/package.nix b/pkgs/by-name/if/ifupdown-ng/package.nix

```suggestion
      --replace-fail '/sbin/ip' '${lib.getExe' iproute2 "ip"}'
```

Ugh, GitHub is being funky, I selected the line where `/sbin/ip` is replaced to a plain `ip`
