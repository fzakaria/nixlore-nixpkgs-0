From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia: unable to resume from suspend
Date: Sat, 17 Jan 2026 23:14:20 +0000
Message-ID: <476690.c3764453096@nixpkgs.nixlore.dev>
In-Reply-To: <476690@nixpkgs.nixlore.dev>
References: <476690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476690#issuecomment-3764453096
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happens with 

`hardware.nvidia.powerManagement.enable = true;`

not with

`hardware.nvidia.powerManagement.enable = false;`.

Since that is the default, it is a user error.

at https://nixos.wiki/wiki/Nvidia it says:

    # Nvidia power management. Experimental, and can cause sleep/suspend to fail.
    # Enable this if you have graphical corruption issues or application crashes after waking
    # up from sleep. This fixes it by saving the entire VRAM memory to /tmp/ instead 
    # of just the bare essentials.
