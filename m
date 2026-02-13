From: "TheNarratorsFrevor" <TheNarratorsFrevor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11
Date: Fri, 13 Feb 2026 13:30:03 +0000
Message-ID: <489947.c3897262330@nixpkgs.nixlore.dev>
In-Reply-To: <489947@nixpkgs.nixlore.dev>
References: <489947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489947#issuecomment-3897262330
X-GitHub-Login: TheNarratorsFrevor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This build fails due to changes in the 6.19 kernel. fix (temporarily) by pinning your kernel to 6_18

`
boot.kernelPackages = pkgs.linuxPackages_6_18;
`
