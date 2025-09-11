From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scx.full: 1.0.15 -> 1.0.16
Date: Thu, 11 Sep 2025 19:13:02 +0000
Message-ID: <441495.c3282312469@nixpkgs.nixlore.dev>
In-Reply-To: <441495@nixpkgs.nixlore.dev>
References: <441495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441495#issuecomment-3282312469
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well yeah, r-ryantm has more information - it knows which package it was updating. So it takes the information straight from there.

In CI we need to match rebuilds with touched files. But we don't have good heuristics on which files "belong to a package", yet. This PR only touches json files. Neither OfBorg, nor GHA CI have ever been able to ping in that case.
