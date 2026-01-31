From: "powerofthe69" <powerofthe69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vintagestory: add update script
Date: Sat, 31 Jan 2026 18:30:29 +0000
Message-ID: <483655.rc2749836788@nixpkgs.nixlore.dev>
In-Reply-To: <483655.patch.e04a480f1173@nixpkgs.nixlore.dev>
References: <483655@nixpkgs.nixlore.dev> <483655.patch.e04a480f1173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483655#discussion_r2749836788
X-GitHub-Login: powerofthe69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vintagestory/update.sh b/pkgs/by-name/vi/vintagestory/update.sh

And then this would be: `new_version="$(curl -sL https://mods.vintagestory.at/api/gameversions | jq -r '.gameversions | map(.name) | last')"`
