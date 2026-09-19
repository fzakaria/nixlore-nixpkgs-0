From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] python3Packages.openai: 2.53.0 -> 3.14.1
Date: Sat, 19 Sep 2026 08:57:50 +0000
Message-ID: <564353.c5740623898@nixpkgs.nixlore.dev>
In-Reply-To: <564353@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353#issuecomment-5740623898
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The code diff looms good, but this likely causes a lot of rebuilds, did you run a rebuild locally ? Do we know what breakage this causes ?
I'm afraid we merge like this and in the staging phase they do a bisect on this and it gets reverted.
Do you think we can try to run a nixpkgs-review ?
