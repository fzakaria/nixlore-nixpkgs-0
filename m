From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] genemichaels: add updateScript, switch to `fetchCrate`, 0.5.13 -> 0.8.5
Date: Sun, 26 Oct 2025 18:08:48 +0000
Message-ID: <455944.c3448741567@nixpkgs.nixlore.dev>
In-Reply-To: <455944@nixpkgs.nixlore.dev>
References: <455944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455944#issuecomment-3448741567
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dan, I found a way to avoid failing tests, like those between 0.5.7 and 0.5.13 (tested with 0.5.10 specifically): fetch from crates.io.
- cons: no `-unstable-` commits
- pros: less tightly integrated with the surrounding libs (which are tagged separately and aren't always stable)

Will push in a mo

(if not desirable, i can reset this to https://github.com/NixOS/nixpkgs/commit/6209ddbf2661af9e9968ee7a47b62258a1ce36e6)
