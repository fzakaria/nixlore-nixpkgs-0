From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.buildMix: compile non-deterministic deps in $out/src
Date: Thu, 04 Jun 2026 11:11:56 +0000
Message-ID: <506184.c4621602978@nixpkgs.nixlore.dev>
In-Reply-To: <506184@nixpkgs.nixlore.dev>
References: <506184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506184#issuecomment-4621602978
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know of any case where a Nix packager would need erlangDeterministicBuilds == true

The short answer is that it's about not bloating the resulting derivation with unnecessary runtime dependencies. 

Take a look at the PR that introduced `erlangDeterministicBuilds` and the history it links to if you'd like a longer answer to your question: https://github.com/NixOS/nixpkgs/pull/271288
