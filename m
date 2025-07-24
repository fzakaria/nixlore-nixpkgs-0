From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir-ls: fix elixir executable in path
Date: Thu, 24 Jul 2025 16:28:47 +0000
Message-ID: <428066.c3114105416@nixpkgs.nixlore.dev>
In-Reply-To: <428066@nixpkgs.nixlore.dev>
References: <428066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428066#issuecomment-3114105416
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That makes sense. hex is a bit awkward to deal with, but realistically nobody wanting elixir-ls will be running without hex installed somewhere. At this point I'm just trying to unbreak what I broke, and then want to hold off on any more changes to this package. Hopefully before too long we won't even be talking about elixir-ls.
