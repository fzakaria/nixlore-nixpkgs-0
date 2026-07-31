From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RapidRAW < 1.6.0 NTLMv2 Credential Leak via UNC Path in lutPath
Date: Fri, 31 Jul 2026 12:23:13 +0000
Message-ID: <547735.c5142815240@nixpkgs.nixlore.dev>
In-Reply-To: <547735@nixpkgs.nixlore.dev>
References: <547735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547735#issuecomment-5142815240
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unstable was already updated to 1.6.0 in #546344.

We can't bring v1.6.0 to 26.05 due to it requiring a newer Rust version (I don't prefer that being relaxed). I can look into backporting the commit with the fix later today.
