From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-networkd: Add missing DHCP/RA "use" options
Date: Thu, 15 Jan 2026 15:24:51 +0000
Message-ID: <480166.c3755398743@nixpkgs.nixlore.dev>
In-Reply-To: <480166@nixpkgs.nixlore.dev>
References: <480166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480166#issuecomment-3755398743
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, thanks for catching that. I just grepped the man-page with:

```
man systemd.network | grep '  Use[^ ]*=$' | sort -u
```

Then checked to see which options were mentioned in `networkd.nix`. I didn't check section-by-section.
