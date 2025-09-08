From: "codethief" <codethief@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox-GuestAdditions: VMSVGA broken again in unstable
Date: Mon, 08 Sep 2025 09:15:27 +0000
Message-ID: <432883.c3265359402@nixpkgs.nixlore.dev>
In-Reply-To: <432883@nixpkgs.nixlore.dev>
References: <432883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432883#issuecomment-3265359402
X-GitHub-Login: codethief
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nipsy 

> I stumbled upon simply using the Xorg modesetting driver instead of this vmware specific one. For me, that seems to work great

I assume this would mean that there'd be no fix for https://github.com/NixOS/nixpkgs/issues/396378 in NixOS 25.11?
