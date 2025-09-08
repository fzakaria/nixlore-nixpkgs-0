From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: build with --enable-default-pie configure option
Date: Mon, 08 Sep 2025 04:33:20 +0000
Message-ID: <439314.c3264562619@nixpkgs.nixlore.dev>
In-Reply-To: <439314@nixpkgs.nixlore.dev>
References: <439314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439314#issuecomment-3264562619
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So is the thinking that the existing instances of `hardeningDisable = [ "pie" ];` were required when we were injecting a flag, because `-no-pie` wouldn’t work, but that doing it this way makes them all work because they’re already trying to pass `-no-pie`?
