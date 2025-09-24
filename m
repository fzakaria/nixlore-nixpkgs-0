From: "teatwig" <teatwig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_wayfire_0.9.0_=E2=86=92_0.10.0?=
Date: Wed, 24 Sep 2025 20:35:28 +0000
Message-ID: <439031.c3330625824@nixpkgs.nixlore.dev>
In-Reply-To: <439031@nixpkgs.nixlore.dev>
References: <439031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439031#issuecomment-3330625824
X-GitHub-Login: teatwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the only plugin currently in nixpkgs (besides the official ones) that was already updated for 0.10 is `wayfire-shadows`.
What's the general course of action for this is in nixpkgs, for example with gnome extensions that aren't compatible with the new version (although less critical there since they don't directly depend on gnome-shell to build)?

Do we just keep them broken until it's clear that they're abandoned?
I assume this would cause issues the next time something triggers them to rebuild.

Do we try to patch them?
From what I've seen so far the API changes in wayfire 0.10 aren't that big, but it would require at least a quick look at each plugin to make sure it still works.
