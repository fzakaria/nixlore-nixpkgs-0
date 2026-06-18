From: "Ambossmann" <Ambossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.python-decouple: migrate to pyproject, enable __structuredAttrs, use finalAttrs
Date: Thu, 18 Jun 2026 15:26:56 +0000
Message-ID: <533001.c4743517725@nixpkgs.nixlore.dev>
In-Reply-To: <533001@nixpkgs.nixlore.dev>
References: <533001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533001#issuecomment-4743517725
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python31{3,4}Packages.nidaqmx` is consistently broken, also on master.

Build failure of `tests.home-assistant-components.gentex_homelink` and `mov-cli` on `aarch64-linux` seems to be caused by `cache.nixos.org` currently serving data with mismatching hashes for some paths. I will rerun the `nixpkgs-review` once that has been sorted out.
