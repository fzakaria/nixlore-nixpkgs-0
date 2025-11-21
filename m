From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/grafana: phones home
Date: Fri, 21 Nov 2025 14:13:09 +0000
Message-ID: <463514.c3563191526@nixpkgs.nixlore.dev>
In-Reply-To: <463514@nixpkgs.nixlore.dev>
References: <463514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463514#issuecomment-3563191526
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 34.120.177.193

stats.grafana.org is what's being turned off with `reporting_enabled=false`. Considering that this is in a google subnet as well (a different IP, but I guess that's either geo distribution via DNS or some dynamic DNS thing on google's end), I'm pretty sure that flipping the default is everything we have to do.
