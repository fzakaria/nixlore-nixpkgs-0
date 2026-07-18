From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bpfilter: init
Date: Sat, 18 Jul 2026 19:54:42 +0000
Message-ID: <543303.c5012695591@nixpkgs.nixlore.dev>
In-Reply-To: <543303@nixpkgs.nixlore.dev>
References: <543303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543303#issuecomment-5012695591
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so the issue with `name = lib.mkDefault name;` itself

```sh
error: In module /home/runner/work/nixpkgs/nixpkgs/nixpkgs/untrusted/nixos/modules/services/networking/bpfilter.nix: expected an option declaration at option path `networking.bpfilter.chains.*.config.name` but got an attribute set with type override
```
