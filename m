From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.43.0 -> 0.44.1
Date: Fri, 29 May 2026 08:35:09 +0000
Message-ID: <525473.c4572654851@nixpkgs.nixlore.dev>
In-Reply-To: <525473@nixpkgs.nixlore.dev>
References: <525473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525473#issuecomment-4572654851
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Wil this not result in /nix/store/sbin
> 
> If I understand correctly, it will allow `gemini-cli` to pick binaries also from `/nix/store/`. Though not sure.

I would be careful about blindly allowing the entire nix store, mine tends to grow into the hundreds of gigabytes, even just doing a search there would be painful. And I wouldn't want it to find every binary that made it in there somehow.
