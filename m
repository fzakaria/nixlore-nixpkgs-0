From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foot: 1.25.0 -> 1.26.0
Date: Fri, 06 Mar 2026 15:18:02 +0000
Message-ID: <496946.c4012353451@nixpkgs.nixlore.dev>
In-Reply-To: <496946@nixpkgs.nixlore.dev>
References: <496946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496946#issuecomment-4012353451
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `generate-alt-random-writes.py` changed and its hash needs to be updated.

Sorry about that, I not only didn't realize that [it wouldn't rebuild on url change](https://ryantm.github.io/nixpkgs/builders/fetchers/#chap-pkgs-fetchers-caveats), but also I forgot I had PGO off and it never fetched it in the first place. Lesson learned, hash updated


Also, `update.sh` seems to be broken since some derivation lacks a `pname` attribute.
