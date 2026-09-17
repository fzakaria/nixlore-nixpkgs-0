From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/moonshine: Improve uinput handling
Date: Thu, 17 Sep 2026 22:08:42 +0000
Message-ID: <564148.c5721889643@nixpkgs.nixlore.dev>
In-Reply-To: <564148@nixpkgs.nixlore.dev>
References: <564148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564148#issuecomment-5721889643
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, looking more at the module, since `hardware.uinput.enable = true;` does set *some* udev rules, is this line necessary if we use `hardware.uinput.enable = true;`?
https://github.com/NixOS/nixpkgs/blob/0838fc1dcca9fd891b0131dd79b7671388c684de/nixos/modules/services/networking/moonshine.nix#L153

This is kinda uncharted territory for me, so this comment might not be valid.
