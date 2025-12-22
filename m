From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{autoUpgrade,switchable-system}: introduce the concepts of switch inhibitors and reboot triggers
Date: Mon, 22 Dec 2025 12:52:29 +0000
Message-ID: <473282.c3681985592@nixpkgs.nixlore.dev>
In-Reply-To: <473282@nixpkgs.nixlore.dev>
References: <473282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473282#issuecomment-3681985592
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also use the reboot triggers to create `/run/reboot-required` automatically, which is used by several tools to show an indication when the system needs to be rebooted after an update.
