From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goofcord: 1.7.1 -> 2.2.0
Date: Fri, 20 Feb 2026 16:20:28 +0000
Message-ID: <487177.c3935847171@nixpkgs.nixlore.dev>
In-Reply-To: <487177@nixpkgs.nixlore.dev>
References: <487177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487177#issuecomment-3935847171
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, GoofCord developer here. First off, thank you for spending your time on this. I've been honing the build process only for my local environment and the release GH actions, so it's probably not perfect for packaging. If there is anything I could do for the next release to make this process easier I would gladly look into it.

First of all, thanks for joining us here (that’s big! I didn’t expect to meet Goofcord’s dev here). I understand your focus on local builds and GHA-based build jobs, but here are some of my recommendations that will hopefully make packaging in Nix much easier:

- We could introduce some environment variables like `GOOFCORD_VENMIC_NODE` and `GOOFCORD_VENBIND_NODE`, or even `GOOFCORD_NATIVE_DIR`, so that in Nix we can simply use these environment variables to point to the Nix-build `venmic` and `venbind` instead of rewriting `node_modules/.../prebuilds`.

Other than that, in my opinion, it’s mainly about building `venmic` and `venbind` themselves, which isn’t really related to Goofcord’s build procedure. 

Feel free to let me know if I’m wrong or if you have better ideas! Btw what do you think @nyabinary.
