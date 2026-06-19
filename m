From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting `meta.problems` cause eval CI to fail!
Date: Fri, 19 Jun 2026 21:25:26 +0000
Message-ID: <523712.c4754795449@nixpkgs.nixlore.dev>
In-Reply-To: <523712@nixpkgs.nixlore.dev>
References: <523712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523712#issuecomment-4754795449
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah something like that will work. We can probably adjust the chunk evaluation code to do a second chunk eval, but only the attributes that were removed.

Should be a relatively straightforward extension of my PR, I can take a stab at it on Monday.
