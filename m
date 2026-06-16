From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] netbox_4_6: init at 4.6.8
Date: Tue, 16 Jun 2026 19:16:13 +0000
Message-ID: <530025.c4722542146@nixpkgs.nixlore.dev>
In-Reply-To: <530025@nixpkgs.nixlore.dev>
References: <530025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530025#issuecomment-4722542146
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've gone through the plugins and updated them to their latest versions. Still don't have a way to test them (other than the ones that I personally use) beyond the fact that the derivation builds.

Yea all good, as long as the compatibility matrix shows them to be compatible with netbox 4.6. Due to the fact that no newer version of netbox exist yet, this is always the case. Some plugins might be broken with the latest version of the plugin for netbox 4.6, but this beyond the scope of nixpkgs.

Could you apply #529981, to get rid of recursion? `git apply https://patch-diff.githubusercontent.com/raw/NixOS/nixpkgs/pull/529981.patch` might work with not to many conflicts.

There is also: https://github.com/NixOS/nixpkgs/pull/531178, but it hasn't been merged yet, so not sure if we should already include it.

Also I'm not sure if the maintainers will allow the plugins being merged in the same commit, as netbox_4_6 itself.
