From: "Soveu" <Soveu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nsncd: /var/run/nscd/socket cannot be created
Date: Sat, 23 Aug 2025 07:49:59 +0000
Message-ID: <432251.c3216546146@nixpkgs.nixlore.dev>
In-Reply-To: <432251@nixpkgs.nixlore.dev>
References: <432251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432251#issuecomment-3216546146
X-GitHub-Login: Soveu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What the hell, that is the one that _should_ be there...
> 
> One last shot in the dark:
> 
> systemd.services.NetworkManager.after = [ "local-fs.target" "systemd-tmpfiles-setup.service" ];
> systemd.services.NetworkManager.after = [ "local-fs.target" "systemd-tmpfiles-setup.service" ];
> 
> This _**should not**_ fix it, but its worth trying for the off-chance it does. If it doesn't, i think i am at the end of my abilities...

I think the same line is here twice?
