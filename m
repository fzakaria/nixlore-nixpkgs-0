From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tutanota-desktop: add electron ozone flags, adopt
Date: Thu, 14 Aug 2025 22:08:09 +0000
Message-ID: <431285.r3122226937@nixpkgs.nixlore.dev>
In-Reply-To: <431285@nixpkgs.nixlore.dev>
References: <431285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431285#pullrequestreview-3122226937
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built and runs. I confirmed the wrapper is the ozone wrapper we usually use, and I also confirmed it respects the ozone wayland env var, correctly running wayland-native. I did *not* check whether all features work, i do not know/use tutanota.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
