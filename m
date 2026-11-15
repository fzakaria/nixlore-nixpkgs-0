From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenAsar: Does not play GIFs or videos
Date: Sun, 15 Nov 2026 23:55:17 +0000
Message-ID: <507233.c6903508176@nixpkgs.nixlore.dev>
In-Reply-To: <507233@nixpkgs.nixlore.dev>
References: <507233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507233#issuecomment-6903508176
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hm, I assume parts of the inconsistencies here are just caused by running different versions of discord with/without patches, openasar, or whatever else, more or less temporarily. Either way it's good to see that you could at least partially reproduce my case of "just removing `EnableDrDc` isn't enough" (and the additional change in your PR isn't _just_ for me)

unless you're super curious and/or want to get to the roots of this, I think that's also enough testing to justify your changes + prove that it's fixed with them included
