From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{pyimg4,smart-meter-texas}: fix against asn1 3.x by adding asn1_2
Date: Mon, 24 Aug 2026 04:21:36 +0000
Message-ID: <555937.c5390688919@nixpkgs.nixlore.dev>
In-Reply-To: <555937@nixpkgs.nixlore.dev>
References: <555937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555937#issuecomment-5390688919
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 555937`
Commit: `64192125d7944834852c07de0598ffe88f69086d`

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.asn1_2
- python313Packages.ipsw-parser
- python313Packages.pyimg4
- python313Packages.pymobiledevice3
- python314Packages.asn1_2
- python314Packages.ipsw-parser
- python314Packages.pyimg4
- python314Packages.pymobiledevice3

Built on `x86_64-linux`, 0 failures. This is the full closed set: `asn1_2` is new with only `pyimg4` consuming it, and `pyimg4` -> `ipsw-parser` -> `pymobiledevice3` terminates there.
