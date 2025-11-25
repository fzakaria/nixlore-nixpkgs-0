From: "BrainBacon" <BrainBacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustc
Date: Tue, 25 Nov 2025 19:55:49 +0000
Message-ID: <464967.c3577346329@nixpkgs.nixlore.dev>
In-Reply-To: <464967@nixpkgs.nixlore.dev>
References: <464967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464967#issuecomment-3577346329
X-GitHub-Login: BrainBacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i had a similar problem, and the root cause was that I was using lanzaboote v0.4.2 in my flake and updating to v0.4.3 fixed the issue.
