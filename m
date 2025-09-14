From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.pybind11: 2.13.6 -> 3.0.1
Date: Sun, 14 Sep 2025 21:07:10 +0000
Message-ID: <442242.c3289899409@nixpkgs.nixlore.dev>
In-Reply-To: <442242@nixpkgs.nixlore.dev>
References: <442242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442242#issuecomment-3289899409
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One slightly weird thing here: we do `checkPhase = "ninjaCheckPhase";`, but that is actually `installCheckPhase` because Python, but `ninjaCheckPhase` of course does `runHook preCheck` and `runHook postCheck`. Not sure that’s a problem – you can achieve similar results by reordering the phases, anyway – but thought I should note it.
