From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ersatztv: fix mismatch between environment type firewall port
Date: Tue, 25 Nov 2025 08:26:50 +0000
Message-ID: <464794.r3503795117@nixpkgs.nixlore.dev>
In-Reply-To: <464794@nixpkgs.nixlore.dev>
References: <464794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464794#pullrequestreview-3503795117
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Do the opposite, call `toString`/`toJSON` when setting the environment.

It's better to have typed values. There's precedent in other modules (e.g: paperless)
