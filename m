From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: add sdl3 dependencies
Date: Tue, 02 Sep 2025 14:40:05 +0000
Message-ID: <431471.c3245644603@nixpkgs.nixlore.dev>
In-Reply-To: <431471@nixpkgs.nixlore.dev>
References: <431471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431471#issuecomment-3245644603
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I _think_ upstream is focusing on the sdl3 version, so long term we probably want to wait until it's stable and then make it the only version built by default.  Maybe make a breaking change that splits the package in nixpkgs (`xfreerdp`, `sdl3-freerdp`) etc?
