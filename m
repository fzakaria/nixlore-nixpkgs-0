From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: btop: colour theme resets when older btop is deleted
Date: Fri, 05 Dec 2025 13:45:03 +0000
Message-ID: <460344.c3616988841@nixpkgs.nixlore.dev>
In-Reply-To: <460344@nixpkgs.nixlore.dev>
References: <460344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460344#issuecomment-3616988841
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you _can_ configure themes by name if they are in the (user) theme dir, that's at least described in https://github.com/aristocratos/btop/issues/443#issuecomment-1274012592.

So you could wrap btop with --theme-dir flag, pointing to the theme dir of the current version, and then use something like home manager to set the theme by name (in a read-only config, that is). I didn't tried this out, just thought it might solve the issue for some nix related use cases.

Anyway, would love to get feedback if my patch is working for others, we could potentially apply it downstream in case we are confident and upstream doesn't want it.
