From: "omares" <omares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcc: 0.211.1 -> 0.300.3
Date: Sat, 10 Jan 2026 19:10:32 +0000
Message-ID: <478712.c3733400209@nixpkgs.nixlore.dev>
In-Reply-To: <478712@nixpkgs.nixlore.dev>
References: <478712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478712#issuecomment-3733400209
X-GitHub-Login: omares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has no vendor directory, so we have to download the dependencies via the `-mod=mod` go flag in the module fetching phase.
