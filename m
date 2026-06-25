From: "mattdale77" <mattdale77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gnome-remote-desktop: Cannot enable remote login as gnome-remote-desktop-configuration service does not have pkenv in PATH
Date: Thu, 25 Jun 2026 21:29:21 +0000
Message-ID: <535360.c4804320222@nixpkgs.nixlore.dev>
In-Reply-To: <535360@nixpkgs.nixlore.dev>
References: <535360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535360#issuecomment-4804320222
X-GitHub-Login: mattdale77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You need to enable polkit for pkexec to be available.
> 
> ```
> security.polkit.enable = true;
> ```

pkexec is available at /run/wrappers/bin/pkexec

Are you suggesting that explicitly enabling it will put it on a different path available to the gnome service?
