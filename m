From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `hyprsplit`
Date: Wed, 23 Jul 2025 06:41:43 +0000
Message-ID: <427149.c3106064903@nixpkgs.nixlore.dev>
In-Reply-To: <427149@nixpkgs.nixlore.dev>
References: <427149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427149#issuecomment-3106064903
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hyprland was updated so hyprsplit has to be bumped as well. There doesn't seem to be a new tag upstream so I opened an issue: [shezdy/hyprsplit#55](https://github.com/shezdy/hyprsplit/issues/55)
> 
> My bad. I didn't investigate at all why the build failure happened

All good, I was just posting my findings. Upstream has tagged the code that is compatible with our version of Hyprland and I have opened a PR that fixes the build.
