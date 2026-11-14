From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] virtualbox: avoid rebuilding for extpack; fix VBoxVolInfo and VBoxDxVk
Date: Sat, 14 Nov 2026 03:40:59 +0000
Message-ID: <579213.c6871140273@nixpkgs.nixlore.dev>
In-Reply-To: <579213@nixpkgs.nixlore.dev>
References: <579213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579213#issuecomment-6871140273
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Yarny0 Nix store files cannot carry a setuid bit, so the hardened wrappers only exist when the NixOS module installs them. That is a real caveat for direct package use.
