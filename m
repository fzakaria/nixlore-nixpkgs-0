From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libopenmpt: 0.8.7 -> 0.8.9
Date: Fri, 28 Aug 2026 22:23:51 +0000
Message-ID: <553340.r5055521682@nixpkgs.nixlore.dev>
In-Reply-To: <553340@nixpkgs.nixlore.dev>
References: <553340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553340#pullrequestreview-5055521682
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 553340 --package libopenmpt`
Commit: `c05ec0238a6b43e1850ece6b4be0c33706297c8d`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- libopenmpt

---

0.8.9 has some security fixes: https://lib.openmpt.org/libopenmpt/2026/08/19/security-updates-0.8.9-0.7.21-0.6.30-0.5.44-0.4.56/

> - [Sec] Possible heap out-of-bounds write when loading SymMOD files containing WAV IMA ADPCM samples (r25623, r25645). See also https://github.com/OpenMPT/openmpt/security/advisories/GHSA-fxf7-wc37-p2cx . Found by Tristan Madani.
> - [Sec] Possible heap out-of-bounds read when loading custom tunings from MPTM files (r25609, r25615).

Needs backporting 0.8.6 -> 0.8.7 bump to stable as well.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
