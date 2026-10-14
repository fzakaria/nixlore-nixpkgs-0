From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] rustplatform.cargoSetupHook: force common system libs
Date: Wed, 14 Oct 2026 20:17:05 +0000
Message-ID: <537108.r5524098574@nixpkgs.nixlore.dev>
In-Reply-To: <537108@nixpkgs.nixlore.dev>
References: <537108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537108#pullrequestreview-5524098574
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Okay, lets do this. Laptop built (excluding firefox, that somehow got stuck and i won't try again), whispers found a few more fixes (only nh broke for my laptop). "normal" systems seem to build, making me believe most of the breaks that will ultimately be caused by this are in leaf packages.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
