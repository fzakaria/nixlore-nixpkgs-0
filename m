From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: add enableHardening option
Date: Sat, 07 Feb 2026 11:31:39 +0000
Message-ID: <484382.c3864343216@nixpkgs.nixlore.dev>
In-Reply-To: <484382@nixpkgs.nixlore.dev>
References: <484382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484382#issuecomment-3864343216
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, I left `User=root` in the dbus service file, and just updated the dbus policy to allow either `root` or `wpa_supplicant` to own the interface.

Does this mean that some things will run as root when activated via dbus? Maybe we should override the setting if `enableHardening` is on which should be possible using `systemd.services.…`.
