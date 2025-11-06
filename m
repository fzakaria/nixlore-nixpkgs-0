From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 1.7.52 -> 2.0.64; use .deb packages
Date: Thu, 06 Nov 2025 08:45:29 +0000
Message-ID: <458871.c3495912586@nixpkgs.nixlore.dev>
In-Reply-To: <458871@nixpkgs.nixlore.dev>
References: <458871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458871#issuecomment-3495912586
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do personally feel that deb packages are "trickier" as we don't have any dependency resolution, but I may be wrong.

I don't know enough about `appImageTools` to judge more deeply, but looking at the minimal number of changes needed to swap it out with `dpkg`, it seems we'd have about as much resolution as using the AppImage? (Superficially, anyway.)

I'm happy to close this PR, it was an interesting proof of concept at least. I can resurrect it if Cursor have Cloudflare/403 issues again.
