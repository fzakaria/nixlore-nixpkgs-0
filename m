From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abc-verifier, yosys, openroad: use external abc-verifier
Date: Mon, 09 Feb 2026 19:27:10 +0000
Message-ID: <487363.c3873448366@nixpkgs.nixlore.dev>
In-Reply-To: <487363@nixpkgs.nixlore.dev>
References: <487363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487363#issuecomment-3873448366
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that in my experience, most of these tools are too sensitive to the abc version to be changing what they recommend, and in some cases they even carry patches that are required (the yosys abc fork for example has patches for wasm compilation; not relevant here, but just to give you an idea.) In fact, we already did this dance once before: https://github.com/NixOS/nixpkgs/pull/322306

I agree it is annoying, but hardware synthesis tools are the kind of tools where you want to minimize risk for users. We should rely on the version the developers want unless they think otherwise, IMO.
