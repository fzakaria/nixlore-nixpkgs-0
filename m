From: "Jerryx0709" <Jerryx0709@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swtch: init at 1.0.1
Date: Wed, 02 Dec 2026 11:39:08 +0000
Message-ID: <590832.c7344216884@nixpkgs.nixlore.dev>
In-Reply-To: <590832@nixpkgs.nixlore.dev>
References: <590832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590832#issuecomment-7344216884
X-GitHub-Login: Jerryx0709
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome and thank you for committing to nixpkgs.
Unfortunately, I don't think this package currently meets the criteria to be included in nixpkgs, mainly due to these points:
- Is the package ready for general use? (Is the package mature enough?)
- How realistic is it that it will be used by other people? 
You can read the criteria for packages [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package).
If you want to target nix users with your project, you could add a [Flake](https://wiki.nixos.org/wiki/Flakes) in the root of your repo or publish it to the Nix User Repository [(NUR)](https://github.com/nix-community/NUR) instead.
Feel free to re-open this PR or create a new one if something changes or you believe that this decision needs reconsideration. Hope to see you again.
