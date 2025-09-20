From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hostapd: BindsTo dependency not working with virtual AP devices created through iw
Date: Sat, 20 Sep 2025 09:33:07 +0000
Message-ID: <429207.c3314856103@nixpkgs.nixlore.dev>
In-Reply-To: <429207@nixpkgs.nixlore.dev>
References: <429207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429207#issuecomment-3314856103
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To be able to use this, I need to create a virtual AP device. From what I researched online, this cannot be done through systemd-networkd, but needs to be set up using iw. I tried these two approaches:

Use `networking.wlanInterfaces`, as `services.hostapd.radios` recommends.
