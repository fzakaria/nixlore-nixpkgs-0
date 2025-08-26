From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/traefik: add plugins option to install Nix-managed plugins
Date: Tue, 26 Aug 2025 12:09:54 +0000
Message-ID: <436793.c3223917126@nixpkgs.nixlore.dev>
In-Reply-To: <436793@nixpkgs.nixlore.dev>
References: <436793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436793#issuecomment-3223917126
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. Well, it's still not even working, so it's still a bit odd to merge. Traefik is picky about its config, and this breaks configs without plugins.

From `nix build -f . traefik.tests`

```
vm-test-run-traefik> traefik # [   17.158990] traefik[1178]: {"level":"error","error":"command traefik error: localPlugins cannot be a standalone element (type map[string]pl
```
