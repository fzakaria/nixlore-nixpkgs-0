From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ciscoPacketTracer{7,8}: use libxml2_13 that has patches for CVEs, fix desktop icons, refactor
Date: Thu, 14 Aug 2025 22:07:04 +0000
Message-ID: <426866.c3189991567@nixpkgs.nixlore.dev>
In-Reply-To: <426866@nixpkgs.nixlore.dev>
References: <426866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426866#issuecomment-3189991567
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unable to build following instructions but `nix-prefetch-url --type sha256 file:///path/to/CiscoPacketTracer822_amd64_signed.deb` did match the expected hash.

Getting the message:

```
       > ***
       > Unfortunately, we cannot download file CiscoPacketTracer822_amd64_signed.deb automatically.
       > Please go to https://www.netacad.com to download it yourself, and add it to the Nix store
       > using either
       >   nix-store --add-fixed sha256 CiscoPacketTracer822_amd64_signed.deb
       > or
       >   nix-prefetch-url --type sha256 file:///path/to/CiscoPacketTracer822_amd64_signed.deb
       >
       > ***
```
