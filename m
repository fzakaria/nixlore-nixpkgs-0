From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/config/i18n: unsupported locales detected: "C"
Date: Fri, 07 Nov 2025 21:04:13 +0000
Message-ID: <458078.c3504952658@nixpkgs.nixlore.dev>
In-Reply-To: <458078@nixpkgs.nixlore.dev>
References: <458078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458078#issuecomment-3504952658
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Try `C.UTF-8`
> 
> That works. But, as written in my initial post under _Additional context_, that’s not what I want to use.
> 
> `C.UTF-8` is **not the same** as `C`. See, for example, here: https://unix.stackexchange.com/a/564305

I'm saying this because I have had the exact same issue but for my locale. So I checked the whole list in the nix logs and voila my old locale setting was nowhere to be found
