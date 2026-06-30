From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] rustplatform.cargoSetupHook: force common system libs
Date: Tue, 30 Jun 2026 23:13:05 +0000
Message-ID: <537108.c4848664497@nixpkgs.nixlore.dev>
In-Reply-To: <537108@nixpkgs.nixlore.dev>
References: <537108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537108#issuecomment-4848664497
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m *kind of fine* with letting leaf packages break if we do cleanups during the cycle for popular stuff and just let maintainers pick up the rest as it trickles down to unstable.
