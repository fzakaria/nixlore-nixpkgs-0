From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio-{,headless,demo,space-age}{,-experimental}: migrate to by-name
Date: Tue, 24 Nov 2026 01:33:43 +0000
Message-ID: <581831.c7119222149@nixpkgs.nixlore.dev>
In-Reply-To: <581831@nixpkgs.nixlore.dev>
References: <581831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581831#issuecomment-7119222149
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would this fix r-ryantm not posting automatic updates for factorio-experimental? I was going to try and investigate that issue further, but even better if it's already solved.

No, I'm pretty sure that's because r-ryantm can't actually build the derivation to test it - e.g. https://nixpkgs-update-logs.nixos.org/factorio-space-age/2026-06-23.log - since r-ryantm doesn't have a factorio license key. However, because we put all the versions in one JSON file, when the demo gets updated it updates everything else along with it as a side effect, but unfortunately that doesn't happen at the same frequency.
