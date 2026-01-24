From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slimserver: doesn't start
Date: Sat, 24 Jan 2026 21:18:51 +0000
Message-ID: <477209.c3795524067@nixpkgs.nixlore.dev>
In-Reply-To: <477209@nixpkgs.nixlore.dev>
References: <477209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477209#issuecomment-3795524067
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I found some time to dig into this again. I reworked the slimserver package in #477286 to limit using our perl packages only for the precompiled modules. In my testing on my server, this successfully played content from web, tidal and local. I'd appreciate any feedback on that PR.
