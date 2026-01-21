From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: switch fails in emergency mode or nixos-enter chroot
Date: Wed, 21 Jan 2026 09:25:00 +0000
Message-ID: <482080.c3777044557@nixpkgs.nixlore.dev>
In-Reply-To: <482080@nixpkgs.nixlore.dev>
References: <482080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482080#issuecomment-3777044557
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the UX, `nixos-rebuild switch` can first check if it is running on a live NixOS system with all requirements and only then continue. Otherwise show error message, which can include that `boot` should be used in chroot. Don't even try to do things when it's clear that they will fail.
