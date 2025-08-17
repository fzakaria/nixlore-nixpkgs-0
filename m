From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] various: unpin old GCCs
Date: Sun, 17 Aug 2025 00:27:01 +0000
Message-ID: <434139.c3193999211@nixpkgs.nixlore.dev>
In-Reply-To: <434139@nixpkgs.nixlore.dev>
References: <434139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434139#issuecomment-3193999211
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it’s pretty cursed. At the risk of going outside the bounds of easy cases, I have followed the lead of Arch and simply disabled ray tracing on 32‐bit AMDVLK – they turned it off years ago, probably in response to this exact issue, and nobody seems to have noticed. Presumably every game that uses ray tracing is 64 bit anyway.
