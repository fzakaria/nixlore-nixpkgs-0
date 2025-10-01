From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_latest_libre: mark as broken
Date: Wed, 01 Oct 2025 08:44:32 +0000
Message-ID: <447562.c3355341123@nixpkgs.nixlore.dev>
In-Reply-To: <447562@nixpkgs.nixlore.dev>
References: <447562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447562#issuecomment-3355341123
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 
All the other distributions that package it, are really not daily drivable(GNU approved). You could maybe make a case for trisquel, but it still has the too out of date problem if not other.
It really makes nixos the only distribution that offers both the freedom with `allowUnfree = false;`, but also working like a normal linux distribution(working installer, working services, working packages, working whatever else is needed).

If the update script is broken, then I would be interested to post [this kind of PRs](https://github.com/NixOS/nixpkgs/pull/447657) updating the libre kernel whenever new versions come up.
