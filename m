From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: 2025.10.13.00 -> 2026.01.05.00
Date: Thu, 15 Jan 2026 23:17:03 +0000
Message-ID: <477363.c3757339113@nixpkgs.nixlore.dev>
In-Reply-To: <477363@nixpkgs.nixlore.dev>
References: <477363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477363#issuecomment-3757339113
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All of these libraries need updating in one go. `watchman`’s update script does it, but I think @r-ryantm doesn’t manage to run it for whatever reason. I guess we should add comments to these packages telling it not to try.

Edit: Oh, this isn’t an @r-ryantm PR though :) You’ll need to run `watchman`’s update script and then probably fix the twenty things they broke this time around.
