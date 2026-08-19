From: "elliotberman" <elliotberman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uefi-firmware-parser: fix pname to match dist metadata
Date: Wed, 19 Aug 2026 03:16:31 +0000
Message-ID: <554072.c5337067087@nixpkgs.nixlore.dev>
In-Reply-To: <554072@nixpkgs.nixlore.dev>
References: <554072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554072#issuecomment-5337067087
X-GitHub-Login: elliotberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems reasonable! @brianmcgillion could you also make sure there's a `warnAlias` for the rename?

I think it makes sense to leave `pkgs/by-name/ue/uefi-firmware-parser/package.nix` as the current name since that's the name of the GitHub project and the associated binary (still need to do `python3Packages.uefi{-firmware ->}-paser`)
