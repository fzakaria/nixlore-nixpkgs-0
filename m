From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/syncthing: fix defaults config and use PATCH for settings
Date: Sun, 14 Jun 2026 05:45:38 +0000
Message-ID: <529449.c4700838291@nixpkgs.nixlore.dev>
In-Reply-To: <529449@nixpkgs.nixlore.dev>
References: <529449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529449#issuecomment-4700838291
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think so. As I said, with immutable settings, it'd be easy to reach a broken state of the settings, as described in the linked iasues. I am open though to ideas that will change the complete design of this module such that mutable or immutable settings could be used, without allowing either of them to break the config.
