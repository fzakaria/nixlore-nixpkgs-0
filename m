From: "soup6020" <soup6020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: retroarch: vulkan video backend broken under wayland
Date: Tue, 26 Aug 2025 20:56:04 +0000
Message-ID: <437261.c3225704117@nixpkgs.nixlore.dev>
In-Reply-To: <437261@nixpkgs.nixlore.dev>
References: <437261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437261#issuecomment-3225704117
X-GitHub-Login: soup6020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still fairly new to packaging with Nix, so I'm not sure if what I did was correct. I attempted to create a local override that used the relevant commit, and I was met with build failures. The same happened if I attempted to use the latest commit. The CI checks seem to be passing fine on libretro's side though, so there must be a requisite step I'm missing. I'm not sure when upstream plans to create a new stable release, they don't seem to follow a very rigid schedule.
