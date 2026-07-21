From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mpi4py: follow upstream checkPhase
Date: Tue, 21 Jul 2026 11:03:39 +0000
Message-ID: <449436.c5033168284@nixpkgs.nixlore.dev>
In-Reply-To: <449436@nixpkgs.nixlore.dev>
References: <449436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449436#issuecomment-5033168284
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The setup is complicated enough for Macs with its three hostnames. Now `socket.gethostname()` resolves to just `sweeping-filly` and that fails to resolve.

How about you yank these tests with these stupid assumptions instead?
