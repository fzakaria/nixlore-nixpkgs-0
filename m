From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.sacremoses: 0.0.35 -> 0.1.1
Date: Tue, 17 Feb 2026 18:08:02 +0000
Message-ID: <491271.r3815461847@nixpkgs.nixlore.dev>
In-Reply-To: <491271@nixpkgs.nixlore.dev>
References: <491271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491271#pullrequestreview-3815461847
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for backtracking on the approval (haven't had my morning caffeine yet). My suggestions 1) replace `rec` with `finalAttrs:` which is now possible in Python (makes overriding package settings _much_ easier), 2) modernize the derivation to the current build settings, and 3) pick a wee tiny nit about alphabetization.

I'm really glad you did this.
