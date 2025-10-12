From: "matthiasdotsh" <matthiasdotsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos no longer boots since kernel 6.17
Date: Sun, 12 Oct 2025 07:04:51 +0000
Message-ID: <449939.c3394004732@nixpkgs.nixlore.dev>
In-Reply-To: <449939@nixpkgs.nixlore.dev>
References: <449939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449939#issuecomment-3394004732
X-GitHub-Login: matthiasdotsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My next step would be to downgrade my config to nixos-25.05.

However, this does not work yet, because 6.17 requires zfs >= 2.4.0-rc2.
This version of zfs_unstable, this is currently only available in nixos-unstable and not in nixos-25.05.
