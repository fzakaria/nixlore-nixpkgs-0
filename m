From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: No EGL / GL configurations available across GPU terminals (Kitty, Ghostty, Alacritty) on Intel Broadwell
Date: Tue, 06 Oct 2026 12:03:40 +0000
Message-ID: <557626.c6015823538@nixpkgs.nixlore.dev>
In-Reply-To: <557626@nixpkgs.nixlore.dev>
References: <557626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557626#issuecomment-6015823538
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you upgraded the whole system and packages and rebooted?  (so that you do not mix different versions of glibc, or at least not in the stuff using mesa transitively)

The glibc upgrade merged on September 28 (3b454549718018467a25fc5d40a910132dc45709) and got to nixos-unstable a day or two later.
