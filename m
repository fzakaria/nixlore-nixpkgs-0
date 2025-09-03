From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gui-for-clash,gui-for-singbox: drop
Date: Wed, 03 Sep 2025 11:03:06 +0000
Message-ID: <437340.c3248769148@nixpkgs.nixlore.dev>
In-Reply-To: <437340@nixpkgs.nixlore.dev>
References: <437340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437340#issuecomment-3248769148
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose an alternative would be to set `meta.hydraPlatforms = [ ];`, so as not to provide gui-for-{clash,singbox} tarballs/builds on cache.nixos.org for future versions?
