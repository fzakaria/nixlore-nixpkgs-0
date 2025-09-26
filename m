From: "pheki" <pheki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pinchflat: add option to override timeZone
Date: Fri, 26 Sep 2025 20:30:02 +0000
Message-ID: <443248.c3340432747@nixpkgs.nixlore.dev>
In-Reply-To: <443248@nixpkgs.nixlore.dev>
References: <443248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443248#issuecomment-3340432747
X-GitHub-Login: pheki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but that's because I assume this is rather uncommon

This is pretty easy to hit if you're using native NixOS containers as they have a separate config from the host: https://nixos.wiki/wiki/NixOS_Containers

>  I also have no idea how all of this interacts with `TZ_DATA_PATH`.

I don't really see the problem, the [pinchflat README](https://github.com/kieraneglin/pinchflat) states that `TZ` is not required and defaults to `UTC`, so everything should work normally even if `TZ` is not provided
