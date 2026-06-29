From: "yvnth" <yvnth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wezterm: 0-unstable-2026-06-22 -> 0-unstable-2026-07-05
Date: Mon, 29 Jun 2026 16:16:18 +0000
Message-ID: <536327.c4834674191@nixpkgs.nixlore.dev>
In-Reply-To: <536327@nixpkgs.nixlore.dev>
References: <536327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536327#issuecomment-4834674191
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What does that update script do that `nix-update-script { extraArgs = [ "--version=branch" ]; };` doesn't?

I was updating wezterm using the script and noticed the update script was still using the old repo owner, so I updated it. I haven't compared it with `nix-update-script { extraArgs = [ "--version=branch" ]; }`.
