From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs/xscreensaver: init
Date: Mon, 15 Dec 2025 01:14:52 +0000
Message-ID: <462242.c3652517611@nixpkgs.nixlore.dev>
In-Reply-To: <462242@nixpkgs.nixlore.dev>
References: <462242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462242#issuecomment-3652517611
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested using this PR as a flake input on my random raspberry pi in 3d printed case project with `programs.xscreensaver.sonar.enable = true`

`sonar` is on the path and the other utils are not in the `environment.systemPackages` as expected. Any other xscreensaver applications that require suid root or other system setup can now be implemented as nixos modules in this structure of `programs.xscreensaver.<name>.enable`

https://github.com/user-attachments/assets/cff7a68a-d85f-4d10-8766-8b055442c5cf
