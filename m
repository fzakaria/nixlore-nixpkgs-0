From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix IFD in nix-snapshotter passthru by stop depending on package.nix from source repo
Date: Wed, 01 Oct 2025 12:16:23 +0000
Message-ID: <444336.c3356041446@nixpkgs.nixlore.dev>
In-Reply-To: <444336@nixpkgs.nixlore.dev>
References: <444336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444336#issuecomment-3356041446
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please move the new expressions into a separate file "nix-snapshotter-lib.nix", and keep the existing package file relatively untouched to make reviewing the diff easier?
