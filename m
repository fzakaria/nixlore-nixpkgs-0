From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/sunshine: sunshine cannot launch any app
Date: Sat, 22 Nov 2025 13:59:51 +0000
Message-ID: <463989.c3566735395@nixpkgs.nixlore.dev>
In-Reply-To: <463989@nixpkgs.nixlore.dev>
References: <463989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463989#issuecomment-3566735395
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think configuring sunshine through the webui doesn't work on nixos. You have to do it declaratively with [services.sunshine.applications](https://search.nixos.org/options?channel=unstable&show=services.sunshine.applications&query=sunshine) etc.

Here you can see comment that contains a link to the maintainer's config: https://github.com/NixOS/nixpkgs/issues/445607#issuecomment-3446916382 (link to actual config: https://github.com/devusb/nix-config/blob/9901ca4706ef2a9e61dc3789a024c5495239875e/hosts/tomservo/default.nix#L91 )
