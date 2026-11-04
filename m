From: "Shafma" <Shafma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dusklight: 2.0.2 -> 2.0.3
Date: Wed, 04 Nov 2026 23:49:34 +0000
Message-ID: <581529.c6645445131@nixpkgs.nixlore.dev>
In-Reply-To: <581529@nixpkgs.nixlore.dev>
References: <581529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581529#issuecomment-6645445131
X-GitHub-Login: Shafma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I noticed after cleaning my store, that one of the mod-only dependencies (specifically yaml-cpp for the randomizer) doesn't get detected by nix because the shared object file for the mod only exists inside a zip in the package output. The mod then obviously doesn't load.
As I understand it, the usual way would be to include a text file in `nix-support/` with the dependency store paths. Would that be the right approach here? If so, should I just manually include this one dependency or generate it somehow?
