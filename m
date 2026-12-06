From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kclvm_cli: vendor Cargo.lock and regenerate it in updateScript, 0.11.0 -> 0.11.2
Date: Sun, 06 Dec 2026 20:47:09 +0000
Message-ID: <598194.c7464655959@nixpkgs.nixlore.dev>
In-Reply-To: <598194@nixpkgs.nixlore.dev>
References: <598194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598194#issuecomment-7464655959
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something to note: `kcl` is on 0.13.3 upstream, but updating past 0.11.2 will require additional derivation changes which I think belong in a follow-up PR.
The 0.11.0 -> 0.11.2 update was made using the new nix-update --generate-lockfile option, so I thought that specific update is relevant here.
