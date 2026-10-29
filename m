From: "LuposX" <LuposX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/linux-kernel: resuming from suspend triggers shutdown/poweroff
Date: Thu, 29 Oct 2026 12:44:40 +0000
Message-ID: <577729.c6497021301@nixpkgs.nixlore.dev>
In-Reply-To: <577729@nixpkgs.nixlore.dev>
References: <577729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577729#issuecomment-6497021301
X-GitHub-Login: LuposX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue and can confirm that

`boot.blacklistedKernelModules = [ "tiny_power_button" ];`

fixes this.

Details:
```
OS: NixOS 26.11 (Zokor) x86_64
Host: Yoga 9 14ITL5
Window Manager: niri 26.04 (Wayland)
Version: nix (Nix) 2.34.9
```
