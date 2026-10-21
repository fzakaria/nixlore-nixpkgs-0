From: "strangeglyph" <strangeglyph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] fluxer-server: init at 0-unstable-2026-10-25
Date: Wed, 21 Oct 2026 09:15:37 +0000
Message-ID: <569846.rc4335049983@nixpkgs.nixlore.dev>
In-Reply-To: <569846.rc4326318167@nixpkgs.nixlore.dev>
References: <569846@nixpkgs.nixlore.dev> <569846.rc4326318167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569846#discussion_r4335049983
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/fluxer/default.nix b/pkgs/servers/web-apps/fluxer/default.nix

Hi, thanks for taking the time to review this (and also the module PR)! Question about this point: I originally split this up to reduce closure size if only some of the services are installed. If I am passing the entire workspace deps to all the services anyway, should I just build the entire workspace outright (and then split up the resulting binaries into individual packages)? I imagine that would reduce build times by a lot, since right now a bunch of deps essentially get compiled half a dozen times.
