From: "Sciencentistguy" <Sciencentistguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atuin: add system-wide atuin program option
Date: Thu, 02 Apr 2026 21:30:02 +0000
Message-ID: <498887.c4180586837@nixpkgs.nixlore.dev>
In-Reply-To: <498887@nixpkgs.nixlore.dev>
References: <498887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498887#issuecomment-4180586837
X-GitHub-Login: Sciencentistguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Largely looks good, one comment is that atuin has a daemon mode which is required for some configurations (such as root-on-zfs). home-manager sets up a systemd user service if you enable the daemon, do you think you could do something similar here?
