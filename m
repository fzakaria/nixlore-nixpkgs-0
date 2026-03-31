From: "preArcMed821" <preArcMed821@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bluetui: Missing dbus runtime dependency
Date: Tue, 31 Mar 2026 20:05:13 +0000
Message-ID: <505434.c4165143718@nixpkgs.nixlore.dev>
In-Reply-To: <505434@nixpkgs.nixlore.dev>
References: <505434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505434#issuecomment-4165143718
X-GitHub-Login: preArcMed821
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer I'm so sorry! Problem solved! It was my fault. I just migrated back to nixos from Fedora and kept my home folder where I had installed bluetui via Cargo. That was taking precedence over the nix store version. One removed all worked ok. Apologies for wasting your time.
