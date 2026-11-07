From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: iwd with eduroam using EAP-TLS - tracking
Date: Sat, 07 Nov 2026 16:27:48 +0000
Message-ID: <583203.c6709833889@nixpkgs.nixlore.dev>
In-Reply-To: <583203@nixpkgs.nixlore.dev>
References: <583203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583203#issuecomment-6709833889
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nacno-toporiame setting `networking.networkmanager.wifi.backend = "iwd"` lets networkmanager configure most networks when using iwd... but it is flakely with 8021x networks - sometimes it works, sometimes it doesnt... i dont think it officially supports configuring tls auth, but nmtui for example displays the relevant config options fine. 

i still had to configure the 8021x for eap-tls manually under `/var/lib/iwd/eduroam.8021x`, but i also have a `/etc/NetworkManager/system-connections/eduroam.nmconnection`
