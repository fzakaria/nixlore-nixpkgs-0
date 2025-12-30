From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yosys-slang: init at 0-unstable-2025-12-15
Date: Tue, 30 Dec 2025 14:55:15 +0000
Message-ID: <472800.rc2653177337@nixpkgs.nixlore.dev>
In-Reply-To: <472800.patch.ca86215dbdf6@nixpkgs.nixlore.dev>
References: <472800@nixpkgs.nixlore.dev> <472800.patch.ca86215dbdf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472800#discussion_r2653177337
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yosys-slang/package.nix b/pkgs/by-name/yo/yosys-slang/package.nix

Do we really need this `pkg-config`? I couldn’t find this dependency mentioned in the [documentation](https://github.com/povik/yosys-slang?tab=readme-ov-file#building), and I also notice that this dependency is not used in some community-maintained packages: [nix-eda](https://github.com/fossi-foundation/nix-eda/blob/22111da4e0517747360ed60c527c8e7609ea5a09/nix/yosys-slang.nix#L50) and [ieda-infra](https://github.com/Emin017/ieda-infra/blob/main/nix/pkgs/yosys-slang/default.nix)
