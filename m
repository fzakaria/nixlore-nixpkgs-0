From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmap: 7.991 -> 7.993
Date: Wed, 02 Dec 2026 21:39:39 +0000
Message-ID: <596816.c7359596984@nixpkgs.nixlore.dev>
In-Reply-To: <596816@nixpkgs.nixlore.dev>
References: <596816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596816#issuecomment-7359596984
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review rev HEAD`
Commit: `e3ce2edd878fc21d23aa9b78c38bfacdedf3c48e` (same tree as `0d6083e4372c`, only the commit message differs)

---
### `x86_64-linux`

  ✅ 21 packages built:

- asn
- crowbar
- das
- embedxpl
- lazynmap
- luminaut
- nagiosPlugins.check_ssl_cert
- netpeek
- nmap
- nmapautomator
- ocsinventory-agent
- python313Packages.netmap
- python313Packages.python-nmap
- python314Packages.netmap
- python314Packages.python-nmap
- rmount
- rustscan
- tests.home-assistant-components.nmap_tracker
- unimap
- wordlists
- zenmap

Also built `nmap.tests.static` and `nmap.override { withLua = false; }`, and smoke-tested both the default and the Lua-less build with `nmap -Pn -sT -sV -p 80` against a local router (plus `-sC` on the default build): both scans completed and detected the service.

Assisted by Claude Code (Claude Opus 5.5).
