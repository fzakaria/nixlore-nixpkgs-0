From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] COSMIC beta 9
Date: Thu, 04 Dec 2025 06:29:05 +0000
Message-ID: <467552.c3610516367@nixpkgs.nixlore.dev>
In-Reply-To: <467552@nixpkgs.nixlore.dev>
References: <467552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467552#issuecomment-3610516367
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ uname -a
Linux build01 6.12.60 #1-NixOS SMP PREEMPT_DYNAMIC Mon Dec  1 10:43:41 UTC 2025 x86_64 GNU/Linux

$ nix build /home/thefossguy/.cache/nixpkgs-review/pr-467552/nixpkgs#nixosTests.{cosmic,cosmic-autologin,cosmic-autologin-noxwayland,cosmic-noxwayland} && realpath result*
/nix/store/67rjmxaypq6iw80xcgflc29fqnyfzxi4-vm-test-run-cosmic
/nix/store/hg5lk2bdfs7cvya28qxsksiwnnnds7zi-vm-test-run-cosmic-autologin
/nix/store/92v90rcx60frhzcj1hkiipw7kn3c28wk-vm-test-run-cosmic-autologin-noxwayland
/nix/store/apl29nyka3d9gqhx9hlmcsy9qwq5r7hj-vm-test-run-cosmic-noxwayland
