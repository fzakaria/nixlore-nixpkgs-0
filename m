From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crlite: init at 1.0.45-unstable-2026-11-30
Date: Tue, 24 Nov 2026 14:48:45 +0000
Message-ID: <580602.c7134987385@nixpkgs.nixlore.dev>
In-Reply-To: <580602@nixpkgs.nixlore.dev>
References: <580602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580602#issuecomment-7134987385
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Skyb0rg007 Do you think this is ready to go? Any thoughts on who to ping w/ commit-bit for a review?

I started on packaging the upstream upki tooling for generating mirror content and making a NixOS module for running a upki mirror. On top of that I have a rough end to end test configuring a client vm and a mirror vm but had to use a fixed blob for the mirror fixture data and I think merging this would be helpful.
