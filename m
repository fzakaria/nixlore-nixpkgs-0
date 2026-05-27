From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.cole-nvim: init at 0-unstable-2026-05-27
Date: Wed, 27 May 2026 13:41:41 +0000
Message-ID: <524664.c4555056977@nixpkgs.nixlore.dev>
In-Reply-To: <524664@nixpkgs.nixlore.dev>
References: <524664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524664#issuecomment-4555056977
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your PR :pray: 

Your plugin is quite new. I'd like to refer you to [the nixpkgs quick start to adding a package](https://github.com/NixOS/nixpkgs/blob/b34d83610cfd10ef6b2fa97b77f5b0f91143ceb8/pkgs/README.md#quick-start-to-adding-a-package):

> How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories. 

At this point, I think it's a bit too early to add cole.nvim to nixpkgs.
I'd suggest you add a flake that exposes a `vimPlugin` to your repo for now. Then, after a few months, if your plugin has gained a user base, resubmit this PR :smile:.
