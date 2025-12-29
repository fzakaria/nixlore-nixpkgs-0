From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/etc-overlay with hardened profile: failed to mount /run/nixos-etc-metadata
Date: Mon, 29 Dec 2025 08:36:00 +0000
Message-ID: <474942.c3695851491@nixpkgs.nixlore.dev>
In-Reply-To: <474942@nixpkgs.nixlore.dev>
References: <474942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474942#issuecomment-3695851491
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that somehow you don't have the erofs kernel module in your initrd. 

Do you have your nixos config publicly accessible online somewhere?
