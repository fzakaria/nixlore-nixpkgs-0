From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjwt: 1.18.1 -> 3.3.2
Date: Sat, 16 May 2026 11:29:20 +0000
Message-ID: <505488.c4466707630@nixpkgs.nixlore.dev>
In-Reply-To: <505488@nixpkgs.nixlore.dev>
References: <505488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505488#issuecomment-4466707630
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Due to [GHSA-q843-6q5f-w55g](https://github.com/benmcollins/libjwt/security/advisories/GHSA-q843-6q5f-w55g) / CVE-2026-44699 can we bump to 3.3.3?

Think we should keep a `libjwt_1` and have a separate `libjwt_3`, AFAIK the CVE is for the v3 only (I haven't looked into it myself properly)
