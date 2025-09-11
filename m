From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.full: No .desktop files generated
Date: Thu, 11 Sep 2025 11:09:35 +0000
Message-ID: <441135.c3279986897@nixpkgs.nixlore.dev>
In-Reply-To: <441135@nixpkgs.nixlore.dev>
References: <441135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441135#issuecomment-3279986897
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/441994#issuecomment-3279705976

The fix is included in qt 6.10 which should release in the coming months.

If you want it to work now you can always cherry-pick my commit on top of nixos-25.05 but be aware that this will recompile a lot of packages.
