From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kafka-python: re-init at 2.3.2
Date: Fri, 12 Jun 2026 09:29:42 +0000
Message-ID: <441688.c4689631236@nixpkgs.nixlore.dev>
In-Reply-To: <441688@nixpkgs.nixlore.dev>
References: <441688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441688#issuecomment-4689631236
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/nixpkgs-ci, is the above tag removal expected? This PR *does* add a new package (albeit it did exist previously) and the only reason I can think of is that the CI associates `has: package (new)` with a new entry in `nix-env` or similar when querying available attributes. There's no new attribute here due to the alias, but it's still a new package. Is this something to be fixed and feasible if that?
