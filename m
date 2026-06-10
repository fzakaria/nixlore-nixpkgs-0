From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: missing build-ids for shared objects
Date: Wed, 10 Jun 2026 06:11:47 +0000
Message-ID: <530223.c4667110409@nixpkgs.nixlore.dev>
In-Reply-To: <530223@nixpkgs.nixlore.dev>
References: <530223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530223#issuecomment-4667110409
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, `--reset` should do that just fine. Anyway, if it crashes specifically with the dGPU, I would assume this is some sort of Nvidia driver bug (again). Can you try running it with Nouveau instead? Also, I'm pretty sure you shouldn't be running Steam itself on the dGPU anyway, as Proton is generally smart enough to pick the right GPU for just the game.
