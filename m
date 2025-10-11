From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woodpecker-server: 3.10.0 -> 3.11.0-rc.0
Date: Sat, 11 Oct 2025 07:52:29 +0000
Message-ID: <449024.c3393036295@nixpkgs.nixlore.dev>
In-Reply-To: <449024@nixpkgs.nixlore.dev>
References: <449024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449024#issuecomment-3393036295
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let's not update to a release candidate.

I guess this is a bug in the update script, but not even sure why woodpecker needs a custom update script given the updates are github releases?

*edit* I guess it's because the default update script can't update common.nix
