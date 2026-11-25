From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upki: 1.0.3 -> 1.0.4
Date: Wed, 25 Nov 2026 20:30:47 +0000
Message-ID: <593220.rc4700505256@nixpkgs.nixlore.dev>
In-Reply-To: <593220.rc4699726759@nixpkgs.nixlore.dev>
References: <593220@nixpkgs.nixlore.dev> <593220.rc4699726759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593220#discussion_r4700505256
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upki/package.nix b/pkgs/by-name/up/upki/package.nix

I added the upstream example and would be happy to change wording there to make it clearer that it could be used directly. My only hesitation is that I _haven't_ been using it directly, because I personally use the NixOS module, so it's a bit chicken/egg :laughing: 

In a perfect world it'd be nice to maintain one set of systemd bits in a place where both NixOS & other distros could equally benefit. I just think we have to figure out whether the places where the two differ are meaningful, and whether the differences can be reconciled or if some are NixOS-specific in a way that wouldn't be appropriate for the upstream.

Does that make sense?
