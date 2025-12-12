From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victorialogs: 1.38.0 -> 1.39.0
Date: Fri, 12 Dec 2025 19:49:02 +0000
Message-ID: <467070.c3647917835@nixpkgs.nixlore.dev>
In-Reply-To: <467070@nixpkgs.nixlore.dev>
References: <467070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467070#issuecomment-3647917835
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay stupid me. I did not realize, that the syscall table for aarch64 is a different one than the x86-64, so victorialogs is missing the same syscall that was missing for victoriametrics (mincore). Ill add that in a separat PR including the 1.40.0 bump.
