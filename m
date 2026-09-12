From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrfs: escape paths for scrubbing
Date: Sat, 12 Sep 2026 03:03:09 +0000
Message-ID: <537569.c5643035695@nixpkgs.nixlore.dev>
In-Reply-To: <537569@nixpkgs.nixlore.dev>
References: <537569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537569#issuecomment-5643035695
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This means mount points that contain spaces or other characters that need escaping can still be used.

I authored a pull request (#559627) which refactored the autoscrub services, which in turn included escaping and adding a test for exactly this situation. Unless I missed something, this should make this pr obsolete.
