From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cockpit: add plugin system; cockpit-zfs: init at 1.2.12-2
Date: Sun, 30 Nov 2025 20:53:36 +0000
Message-ID: <465963.c3593360517@nixpkgs.nixlore.dev>
In-Reply-To: <465963@nixpkgs.nixlore.dev>
References: <465963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465963#issuecomment-3593360517
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for your review !
> I have never done any integration tests with nix I'll try to learn how to do this in the next few days.

You can add this situation to the test that is there already, like a plugin that has a page that runs gnu hello and if it's not there it fails and the plugin has pkgs.hello in the passthru.
