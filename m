From: "yannhodiesne" <yannhodiesne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: 2608 -> 2612, fix updateScript
Date: Wed, 11 Nov 2026 19:45:16 +0000
Message-ID: <586798.c6805629200@nixpkgs.nixlore.dev>
In-Reply-To: <586798@nixpkgs.nixlore.dev>
References: <586798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586798#issuecomment-6805629200
X-GitHub-Login: yannhodiesne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there's an oversight on my part, the update bot still won't work because it is not running on an aarch64 host, so it will error out before committing the changes

I will look into that and either add it to this PR if I find a solution, or send a new one
Either way, the --version-regex follows more closely the documented way of using this script according to https://wiki.nixos.org/wiki/Nixpkgs/Automatic_Updates

EDIT: I'm stopping my attempts at solving it, the more I look at it the more I'm convinced the best solution is to give @r-ryantm a aarch64 house, but it's out of our scope
