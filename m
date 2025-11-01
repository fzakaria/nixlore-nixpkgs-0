From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ipopt: cleanup
Date: Sat, 01 Nov 2025 23:01:46 +0000
Message-ID: <453929.r3407818130@nixpkgs.nixlore.dev>
In-Reply-To: <453929@nixpkgs.nixlore.dev>
References: <453929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453929#pullrequestreview-3407818130
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

overall looks sane, but why are we removing the enable flags? Maintenance load of all the permutations acting potentially unpredictable? Or is there just no scenario in which having them just enabled hurts?

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
