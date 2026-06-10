From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastfetch: 2.62.1 -> 2.63.1
Date: Wed, 10 Jun 2026 09:50:02 +0000
Message-ID: <519824.c4668798279@nixpkgs.nixlore.dev>
In-Reply-To: <519824@nixpkgs.nixlore.dev>
References: <519824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519824#issuecomment-4668798279
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just saw this this, `libefl` pulls `gtk2` via ubuntu themes -> gtk-engine-murrine. We need to get rid of gtk2, not make more use of it. I am not a fan. This added almost a GB of closure size to my system, *and* questionable dependencies. I'll run a custom override of `fastfetch` now i guess....
