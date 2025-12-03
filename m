From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] COSMIC beta 9
Date: Wed, 03 Dec 2025 20:26:33 +0000
Message-ID: <467552.c3608705752@nixpkgs.nixlore.dev>
In-Reply-To: <467552@nixpkgs.nixlore.dev>
References: <467552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467552#issuecomment-3608705752
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests pass on `aarch64-linux`.
```
$ uname -a
Linux build05 6.12.60 #1-NixOS SMP Mon Dec  1 10:43:41 UTC 2025 aarch64 GNU/Linux

$ nix build /home/thefossguy/.cache/nixpkgs-review/pr-467552/nixpkgs#nixosTests.{cosmic,cosmic-autologin,cosmic-autologin-noxwayland,cosmic-noxwayland} &&  realpath result*
/nix/store/ynvwg323l1gbzrvbanxklsvfc0vs4phk-vm-test-run-cosmic
/nix/store/1pdiz7z1acb9lz6q64g9zwjwb5xk285m-vm-test-run-cosmic-autologin
/nix/store/60rjpn34c2gpnnky2ly66frv25pga4q2-vm-test-run-cosmic-autologin-noxwayland
/nix/store/cqaia38yxd8cmwypinb3z7rpmqjr78d3-vm-test-run-cosmic-noxwayland
