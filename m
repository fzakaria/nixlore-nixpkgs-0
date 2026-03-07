From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/drupal: database config doesn't map to anything meaningful
Date: Sat, 07 Mar 2026 17:43:32 +0000
Message-ID: <431839.c4017004800@nixpkgs.nixlore.dev>
In-Reply-To: <431839@nixpkgs.nixlore.dev>
References: <431839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431839#issuecomment-4017004800
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to mark this as closed since I suspect that there isn't a nix-forward solution. The database that gets created in mysql uses the credentials defined in the nix config, and the Drupal install profile appears to be in the state of mind of wanting to confirm your credentials before just installing the site. I'd say this is expected behavior.
