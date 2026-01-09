From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: Clarify the need to update the channel after changing it
Date: Fri, 09 Jan 2026 18:48:24 +0000
Message-ID: <478487.c3730162520@nixpkgs.nixlore.dev>
In-Reply-To: <478487@nixpkgs.nixlore.dev>
References: <478487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478487#issuecomment-3730162520
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Ah nice, it notices the change, when continuing with the "lustration".~~
**Edit:** Probably because of a manual change of `stateVersion`, I'm tired.
```bash
$ nix-env -f '<nixpkgs>' -iA nixos-install-tools
replacing old 'nixos-install-tools-26.05pre921317.16c7794d0a28'
installing 'nixos-install-tools-25.11.3357.d351d0653aeb'
```
We still should change the documentation though.
