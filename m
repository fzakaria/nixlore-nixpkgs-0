From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: fix segfaults and test timeout on darwin
Date: Sun, 26 Jul 2026 12:36:40 +0000
Message-ID: <545925.c5083495656@nixpkgs.nixlore.dev>
In-Reply-To: <545925@nixpkgs.nixlore.dev>
References: <545925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545925#issuecomment-5083495656
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@t0yv0 I'm not opposed to merging this to get Sage tests working ASAP, but, to be clear, I think this is going in the wrong direction, in the sense that ideally we'd find out why enabling threads is a problem (brew ships a working Sage with NTL threads enabled, for example). Can you remind me what went wrong with the aarch64-darwin Sage build with NTL threads enabled?
