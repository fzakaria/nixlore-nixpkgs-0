From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Change networking.firewall.checkReversePath to "loose"
Date: Sun, 23 Aug 2026 08:58:35 +0000
Message-ID: <550306.r5002037641@nixpkgs.nixlore.dev>
In-Reply-To: <550306@nixpkgs.nixlore.dev>
References: <550306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550306#pullrequestreview-5002037641
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to break `nix-build -A nixosTests.firewall-nftables`.
