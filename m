From: "powerofthe69" <powerofthe69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vintagestory: add update script
Date: Sat, 31 Jan 2026 18:29:11 +0000
Message-ID: <483655.rc2749835287@nixpkgs.nixlore.dev>
In-Reply-To: <483655.patch.e04a480f1173@nixpkgs.nixlore.dev>
References: <483655@nixpkgs.nixlore.dev> <483655.patch.e04a480f1173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483655#discussion_r2749835287
X-GitHub-Login: powerofthe69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix

And then this could be changed to be:
`url = "https://cdn.vintagestory.at/gamefiles/${finalAttrs.branch}/vs_client_linux-x64_${finalAttrs.version}.tar.gz";`
