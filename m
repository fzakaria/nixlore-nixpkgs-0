From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud-notify_push: automatically install notify_push nextcloud app
Date: Sun, 09 Nov 2025 12:53:16 +0000
Message-ID: <451501.c3508267684@nixpkgs.nixlore.dev>
In-Reply-To: <451501@nixpkgs.nixlore.dev>
References: <451501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451501#issuecomment-3508267684
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, we should add a changelog entry then. I always set mutable apps explicitly, so I didn't notice that the default changed.

> By default, the module enables the app store if no extraApps are set, and disables it if there are. So my apps weren't getting updated.

Maybe auto updates should throw an assert if the apps are not mutable? 

> In my case the app that broke was actually group folders, which wasn't getting updated and was incompatible with the latest version of Nextcloud.

Oh yeah, we had the same problem, but unrelated to this change here.
