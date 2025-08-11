From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox-GuestAdditions: VMSVGA broken again in unstable
Date: Mon, 11 Aug 2025 17:59:19 +0000
Message-ID: <432883.c3176185818@nixpkgs.nixlore.dev>
In-Reply-To: <432883@nixpkgs.nixlore.dev>
References: <432883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432883#issuecomment-3176185818
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mesa 25.2 removed XA entirely. I don't know how xf86videovmware works without it, or if it is even _supposed to_. We can drop it as well if it doesn't.
