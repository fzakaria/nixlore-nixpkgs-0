From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] major updates 2026-01-21
Date: Fri, 01 May 2026 09:48:16 +0000
Message-ID: <482364.c4358763695@nixpkgs.nixlore.dev>
In-Reply-To: <482364@nixpkgs.nixlore.dev>
References: <482364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482364#issuecomment-4358763695
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR is three months old and contains 1238 commits. I don't know what you are referring to.

Well, I now noticed due to a rhythm update that one of the packages have been upgraded to a version, which requires netbox 4.5

> If there are packages that you want to exclude from python-updates in the future you can set passthru.skipBulkUpdate.

Back then when I packaged most of these plugins, there was no option like this.

> And if this is about netbox plugins, why are they in the python package set in the first place? They should be in a packge set local to netbox instead.

How to do this? Should I add all plugin packages to the individual `netbox_X_Y` folder in `pkgs/by_name/ne/` and make options in the module to enable them? I've read about it in nixpkgs manual, but it doesn't make sense to make to add netbox  plugins as a package set, yet. However I think I like the idea of defining an individual set for each version, because this may enable multiple versions of the plugin being available, for the different versions of netbox available in nixpkgs.
