From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: always attempt to restart these services
Date: Tue, 01 Sep 2026 05:04:01 +0000
Message-ID: <555066.rc3900926922@nixpkgs.nixlore.dev>
In-Reply-To: <555066.patch.21cca471ff47@nixpkgs.nixlore.dev>
References: <555066@nixpkgs.nixlore.dev> <555066.patch.21cca471ff47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555066#discussion_r3900926922
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec-firewall-bouncer.nix b/nixos/modules/services/security/crowdsec-firewall-bouncer.nix

Is there a reason for this not to get the same treatment? I don't think the restarts on the bouncer will handle restarts if this fails first?
