From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] androidndkPackages_{21,23,24,25,26}: drop
Date: Mon, 18 Aug 2025 06:21:33 +0000
Message-ID: <434649.c3195283610@nixpkgs.nixlore.dev>
In-Reply-To: <434649@nixpkgs.nixlore.dev>
References: <434649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434649#issuecomment-3195283610
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yes, these are quite cursed and I was strongly considering nuking them from orbit anyway but didn't get it in time for 25.05.

This is a good first step, I have been somewhat passively looking into moving them all into androidenv since we would be able to automatically figure out which is the LTS based on Android repo metadata, so there would be no more version hardcoding, just LTS and latest, as this PR informally formalizes.
