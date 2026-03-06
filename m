From: "benjamindoron" <benjamindoron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/modsecurity-crs: 3.3.4 -> 4.24.0
Date: Fri, 06 Mar 2026 01:17:35 +0000
Message-ID: <496319.c4008860586@nixpkgs.nixlore.dev>
In-Reply-To: <496319@nixpkgs.nixlore.dev>
References: <496319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496319#issuecomment-4008860586
X-GitHub-Login: benjamindoron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~This isn't ready. Something about the `finalAttrs` pattern doesn't take to being overridden and propagating the changes, which is ironic. Despite my local overlay, `installPhase` still worked on the old CRS, which means that I haven't truly tested this either.~~

~~I've updated my overlay, and I'll test this more thoroughly now.~~

This is working now. There are definitely some new rules, so, expect to be doing some tuning for your application.
