From: "Novuchuu" <Novuchuu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: samba: enable mDNS by default
Date: Sun, 25 Oct 2026 18:06:17 +0000
Message-ID: <576372.c6401231063@nixpkgs.nixlore.dev>
In-Reply-To: <576372@nixpkgs.nixlore.dev>
References: <576372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576372#issuecomment-6401231063
X-GitHub-Login: Novuchuu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a fix for the default, but in case it’s useful in the meantime you can get mDNS by a small override ^-^

`pkgs.samba.override { enableMDNS = true; }`

I haven’t tested discovery from another machine. Note that i think youd still need services.avahi.enable = true on the host.
