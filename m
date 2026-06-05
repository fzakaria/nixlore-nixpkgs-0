From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Cosmic stable 1.0.15
Date: Fri, 05 Jun 2026 13:52:19 +0000
Message-ID: <527825.r4436814391@nixpkgs.nixlore.dev>
In-Reply-To: <527825@nixpkgs.nixlore.dev>
References: <527825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527825#pullrequestreview-4436814391
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could you please split the `cosmic-osd` commit in two? First commit bumping the package and the second one dedup-ing `Cargo.lock` sources? This makes it easier to revert it in the future.
