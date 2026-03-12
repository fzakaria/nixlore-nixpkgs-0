From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $out/share/pixmaps isn't in line with freedesktop specification
Date: Thu, 12 Mar 2026 20:25:54 +0000
Message-ID: <428824.c4049794955@nixpkgs.nixlore.dev>
In-Reply-To: <428824@nixpkgs.nixlore.dev>
References: <428824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428824#issuecomment-4049794955
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've moved everything I'm particularly comfortable touching, and annotated the rest (except for coq, openra_2019, cudatext, and some generic editor files that just need to be handled by someone who knows them properly)

Now I'm leaving it up to package maintainers to figure out what end result they think is best. Generally my principle has been to size down strange sizes, except in the cases of rectangles where you can easily add space to make a square. (examples of this would be #495956 or #498960)

Please mention #497432 and leave the PR as draft if the icon is very large. `nix-index` list will come eventually

Feel free to ping/request review from me if you need help getting the result you want or just need a second pair of eyes!
