From: "cjshearer" <cjshearer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logiops: init
Date: Mon, 25 May 2026 13:52:35 +0000
Message-ID: <511476.c4534787684@nixpkgs.nixlore.dev>
In-Reply-To: <511476@nixpkgs.nixlore.dev>
References: <511476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511476#issuecomment-4534787684
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glad to see we have an official module for this! I'll try this out in a moment, but I thought I should leave some notes before I forget:

On the topic of running as a user, [my module](https://github.com/cjshearer/nixos-config/blob/main/modules/logiops.nix) does that successfully, althought it may be because I'm using `pkgs.logiops_0_2_3`; I've previously found > 0.2.3 to be unreliable.

Also, if it's of any use to anyone, I have some udev rules to restart logiops when a logitech device connects/disconnects. Before those rules, I found that the config would not be applied on reboot unless I restarted the service manually.
