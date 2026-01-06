From: "XBagon" <XBagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.scenedetect: 0.6.6 -> 0.6.7.1
Date: Tue, 06 Jan 2026 16:35:21 +0000
Message-ID: <477042.c3715400738@nixpkgs.nixlore.dev>
In-Reply-To: <477042@nixpkgs.nixlore.dev>
References: <477042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477042#issuecomment-3715400738
X-GitHub-Login: XBagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey! Thanks for the update. You'll need to relax the deps check on click and test if everything works like it should be

Thanks for testing! I built it locally and everything worked fine, it seems my fork was out of date enough to have an older version of click :grimacing:.
Version was downgraded due to issues (https://github.com/Breakthrough/PySceneDetect/issues/521), but it seems they are fixed in the patch 8.3.1 included in nixpkgs.
So I'll patch that and hopefully they'll update click for the next release of scenedetect.
