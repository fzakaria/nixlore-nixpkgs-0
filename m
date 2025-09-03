From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vivictpp: 1.1.0 -> 1.3.0
Date: Wed, 03 Sep 2025 15:58:03 +0000
Message-ID: <438507.c3249848419@nixpkgs.nixlore.dev>
In-Reply-To: <438507@nixpkgs.nixlore.dev>
References: <438507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438507#issuecomment-3249848419
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the update and automation! Basic functionality works, and the update script *sometimes* inserts the correct hashes. Other times, it updated both hashes to the same value, or picked a wrong `withSubprojects.outputHash` (which could have been non-determinism in this awful fetch step). I'm probably holding it wrong, so since it has worked a few times and if you've tested it, I think it's fine to merge for now.
