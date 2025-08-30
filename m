From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [Backport release-25.05] freecad: 1.0.1 -> 1.0.2, various fixes
Date: Sat, 30 Aug 2025 14:25:56 +0000
Message-ID: <434327.c3239302533@nixpkgs.nixlore.dev>
In-Reply-To: <434327@nixpkgs.nixlore.dev>
References: <434327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434327#issuecomment-3239302533
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last i checked i had driver issues and the wayland version wouldn't launch on my unstable system. You tested on WSL it seems, but that too does weird driver things. I did not yet have the confidence in this not breaking for people, though the nix code itself does look fine. I was mostly waiting for a "real" 25.05 user with wayland to go and test this, but i suppose i can look into setting up a VM too. Shouldn't be that hard.
