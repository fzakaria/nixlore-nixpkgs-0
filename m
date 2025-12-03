From: "torgeirsh" <torgeirsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools: buildLayeredImage fails due to missing $stdenv
Date: Wed, 03 Dec 2025 12:44:22 +0000
Message-ID: <455236.c3606686469@nixpkgs.nixlore.dev>
In-Reply-To: <455236@nixpkgs.nixlore.dev>
References: <455236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455236#issuecomment-3606686469
X-GitHub-Login: torgeirsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After searching some more, I found that https://github.com/NixOS/nixpkgs/issues/213641 mentions store corruption. While nix-store --verify didn't discover any problems, I did a full reinstall of Nix, including deleting the entire /nix directory, and that seems to have fixed the problem.
