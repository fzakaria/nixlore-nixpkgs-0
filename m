From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Calamares Installer: Fails on hardware with insecure packages (e.g., Broadcom on Macs)
Date: Mon, 18 Aug 2025 05:29:36 +0000
Message-ID: <426765.c3195147547@nixpkgs.nixlore.dev>
In-Reply-To: <426765@nixpkgs.nixlore.dev>
References: <426765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426765#issuecomment-3195147547
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-opening this issue due to the calameres-nixos-extensions being merged into nixpkgs:
https://github.com/NixOS/calamares-nixos-extensions/issues/65#issuecomment-3193970184

CC @vlinkz

To clarify, the issue that was causing this to be reported (broadcom_sta being marked insecure breaking the installer) has been fixed with #426831, but the issue of there not being a UI option present to allow insecure packages, and/or the poor UX of failing to install insecure packages (such as broadcom_sta) has, as far as I know, not been addressed.
