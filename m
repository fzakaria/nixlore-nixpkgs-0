From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish: 4.0.2 -> 4.0.6
Date: Sat, 13 Sep 2025 09:45:59 +0000
Message-ID: <442360.c3287958397@nixpkgs.nixlore.dev>
In-Reply-To: <442360@nixpkgs.nixlore.dev>
References: <442360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442360#issuecomment-3287958397
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that something weird is up with either fish or atuin, since this breaks the up arrow keybind. Atuin has some logic based on the fish version, but it seems that it isn't detecting the right version.
> 
> I'll try to look into it more later.

This turned out to be a bug in atuin: https://github.com/atuinsh/atuin/pull/2902
