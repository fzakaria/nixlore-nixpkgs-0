From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] river{-classic}: fix build on aarch64
Date: Tue, 28 Jul 2026 01:52:28 +0000
Message-ID: <546515.c5099004681@nixpkgs.nixlore.dev>
In-Reply-To: <546515@nixpkgs.nixlore.dev>
References: <546515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546515#issuecomment-5099004681
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, sorry I missed that this was already patched on main. Could you swap these to two `fetchpatch` patches instead? e.g. `https://codeberg.org/river/river-classic/commit/b1af960e1bea8506c25179775c18f902a5cb8c87.patch` will make this a visible failure whenever upstream gets around to another release.
