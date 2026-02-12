From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] applyPatches: to extendMkDerivation, fix meta.position
Date: Thu, 12 Feb 2026 17:13:02 +0000
Message-ID: <488861.c3892222606@nixpkgs.nixlore.dev>
In-Reply-To: <488861@nixpkgs.nixlore.dev>
References: <488861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488861#issuecomment-3892222606
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I think we have to revert this entirely. At the very least, it runs a bunch of unnecessary phases, and e.g. `fixupPhase` on a patched nixpkgs horribly fucks things up.
