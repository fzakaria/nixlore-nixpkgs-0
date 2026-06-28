From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garage-webui: drop
Date: Sun, 28 Jun 2026 14:49:49 +0000
Message-ID: <534446.c4826452257@nixpkgs.nixlore.dev>
In-Reply-To: <534446@nixpkgs.nixlore.dev>
References: <534446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534446#issuecomment-4826452257
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's also a maintained project here: https://git.deuxfleurs.fr/Deuxfleurs/garage-webadmin.

That's an official project so it's likely to keep being maintained, but it's also still experimental, so I'm not sure if it make sense to package it right now. From the repo:

> [!WARNING]
> This software is not ready to use yet. It also makes the use of API endpoints that have not yet to be released.
>
> Do **not** try to use it on your Garage cluster!

It also seems like their plan is to combine it with the main Garage project when it's actually ready. From https://git.deuxfleurs.fr/Deuxfleurs/garage-webadmin/releases:

> This is a pre-release to preview upcoming features. It will eventually be bundled with Garage and served at the same address as the Admin API

So the package for the standalone version would probably become obsolete once the project is stable
