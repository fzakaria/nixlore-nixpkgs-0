From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.plasma-workspace: plasmashell crash on login
Date: Tue, 03 Mar 2026 18:38:13 +0000
Message-ID: <496163.c3992888766@nixpkgs.nixlore.dev>
In-Reply-To: <496163@nixpkgs.nixlore.dev>
References: <496163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496163#issuecomment-3992888766
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for bothering you. I found the issue. In order to ensure the dgpu does not get attached to the UI i set `KWIN_DRM_DEVICES = "/dev/dri/card2";`, but the path changed after the update somehow to `/dev/dri/card1`.
