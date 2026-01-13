From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS: Systemd unit-linking script rewrite for 60x speedups
Date: Tue, 13 Jan 2026 17:38:51 +0000
Message-ID: <479442.c3745588066@nixpkgs.nixlore.dev>
In-Reply-To: <479442@nixpkgs.nixlore.dev>
References: <479442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479442#issuecomment-3745588066
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Imo rust wouldn't be that big of a deal, the linux kernel already requires rust. I also believe the motivation for this change shouldn't be the speedup during *build*. Downloading go is probably more expensive than the few seconds of bash execution... That said, bash is painful to debug, the motivation should be maintainability here imo.
