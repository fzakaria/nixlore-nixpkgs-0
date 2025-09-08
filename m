From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/firmware: remove restrictive hardware.enableAllFirmware assertion
Date: Mon, 08 Sep 2025 17:12:44 +0000
Message-ID: <441240.c3267207455@nixpkgs.nixlore.dev>
In-Reply-To: <441240@nixpkgs.nixlore.dev>
References: <441240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441240#issuecomment-3267207455
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please add a snippet to the description of `options.hardware.enableAllFirmware` that explicitly mentions needing to configure Nixpkgs to accept unfree packages. This would help reduce the confusion for users who encounter a random evaluation failure on the firmware derivations.

+1 on this overall issue though, it is a bit restrictive. Could we also alternatively just accept either allowUnfree _or_ allowUnfreePredicate? Can the latter even be seen through `pkgs.config`??
