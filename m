From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.dataframe: pin to 0.3.3.6
Date: Fri, 23 Jan 2026 11:21:05 +0000
Message-ID: <479504.c3789791319@nixpkgs.nixlore.dev>
In-Reply-To: <479504@nixpkgs.nixlore.dev>
References: <479504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479504#issuecomment-3789791319
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`callHackage` uses import from derivation, which is disabled on hydra and forbidden in nixpkgs.

What you need to do is insert a version override to dataframe in main.yaml and then run the regenerate script. That should make the override in the configuration-*.nix file obsolete.
