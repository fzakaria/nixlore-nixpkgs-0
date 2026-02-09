From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.redbaron: disable failing test
Date: Mon, 09 Feb 2026 14:55:19 +0000
Message-ID: <486978.r3773774188@nixpkgs.nixlore.dev>
In-Reply-To: <486978@nixpkgs.nixlore.dev>
References: <486978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486978#pullrequestreview-3773774188
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise lgtm. Also if you can change `rec` to use `finalAttrs` pattern. See: https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-2138814370
