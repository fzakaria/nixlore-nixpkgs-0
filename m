From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hyprland: crash (segfault) at launch on nixos-unstable `17f6bd1`
Date: Thu, 31 Jul 2025 02:36:26 +0000
Message-ID: <429271.c3138374377@nixpkgs.nixlore.dev>
In-Reply-To: <429271@nixpkgs.nixlore.dev>
References: <429271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429271#issuecomment-3138374377
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for a detailed report, I also have faced this and ended up pointing to the upstream flake, for a bit... until that also crashed on login, as well. Then I reverted back to nixos unstable and got past it. But, also face crashes frequently when my screens locks or displays turn off. I've had many issues with this last releases / patches but just haven't had time to diagnose/troubleshoot properly..
