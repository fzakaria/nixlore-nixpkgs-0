From: "YvesStraten" <YvesStraten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: Broken EAP-TLS though wpa_supplicant
Date: Sun, 25 Jan 2026 09:57:50 +0000
Message-ID: <480355.c3796344221@nixpkgs.nixlore.dev>
In-Reply-To: <480355@nixpkgs.nixlore.dev>
References: <480355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480355#issuecomment-3796344221
X-GitHub-Login: YvesStraten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Sure they may be issues, but regardless you are breaking peoples systems. Just because there may be an issue doesn't mean you can tell other people what to do. The entire thing about linux is choice and this is removing it.
> 
> Yes, it's a breaking change, I understand this. It was documented, communicated in the NixOS forum and I'm giving you here a very simple solution to your issue: just move the files from location A to location B, this is not removing any "freedom of choice".
> 
> Arguing about whether wpa_supplicant or NixOS is secure or not is pointless.
> 
> > This may work, but that isnt a proper solution. Iwd may not work for some users, or, maybe, someone may just not want to use it. Which is perfectly and totally fine. They shouldnt be forced to use iwd because wpa_supplicant was borked. Also what is stopping iwd from being borked later if we keep this issue in?
> 
> Yes, it's a workaround. No, there's no guarantee that it will continue to work, because storing system-wide configuration in your home directory is fundamentally incorrect, so it may break in the future, when or if iwd is similarly hardened.
> 
> As I said, the proper solution is to move the certificate files to `/etc/wpa_supplicant`.

I will try the workarounds tomorrow and post updates on this issue. I understand that the hardening was undertaken to increase security, and in that case, I feel like the wiki should be updated as most universities just provide or say "use the eduroam installer" which in the current state, does not work. Also, extract from the [official wiki](https://wiki.nixos.org/wiki/Eduroam), which seems to put the certificates in `/etc/ssl/certs/eduroam/cert.pem` (for networkmanager)

Note that some universities just require a certificate some .crt or .pem certificate and authenticate via password, eliminating the need for a .key-file. Stick to your universities instructions for this. 


I would love to update the wiki if moving the certificates works, but I unfortunately do not know how.
