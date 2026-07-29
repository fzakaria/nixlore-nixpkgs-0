From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {lixPackageSets.*.,}npb: init at 0-unstable-2026-07-27
Date: Wed, 29 Jul 2026 22:10:01 +0000
Message-ID: <546792.c5123876476@nixpkgs.nixlore.dev>
In-Reply-To: <546792@nixpkgs.nixlore.dev>
References: <546792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546792#issuecomment-5123876476
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh. I see. Not a lot nixpkgs itself can do about that sadly I think... FWIW NixOS's `programs.command-not-found` should by default be able to handle this package because of `programs.sqlite` (well unless hydra doesn't include programs for packages it hasn't built? not sure)
