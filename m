From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skyemu: comply with freedesktop icon specification
Date: Thu, 19 Feb 2026 05:22:49 +0000
Message-ID: <491528.c3924758702@nixpkgs.nixlore.dev>
In-Reply-To: <491528@nixpkgs.nixlore.dev>
References: <491528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491528#issuecomment-3924758702
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/488709#issuecomment-3906376091

existing issue regarding this, I think we should assume only up to 512 is supported. 

I'm not sure what the full best solution is, of course we can resize, but then the question of which sizes to generate comes into question. technically we could generate every multiple down from whatever the largest given is, but that seems silly, and it's a ton of work depending on how many end up too large.

Alternately we could patch hicolor to enumerate higher resolutions in the index.theme :eyes: but that's kind of a ridiculous suggestion. It would certainly future-proof things though, so I'm not sure I'm even opposed, lol. I might raise this as its own issue or PR just to hear some thoughts.
