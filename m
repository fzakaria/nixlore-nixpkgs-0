From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Wed, 18 Nov 2026 08:22:10 +0000
Message-ID: <552103.c6973089796@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-6973089796
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anybody checked this module with stalwart [v1.1.1](https://github.com/NixOS/nixpkgs/pull/582349) ?

Yes, I'm using it with 1.1.1. Seems to work just fine - found a minor issue with reconciliation in `provision` mode, but I have to further dig into this to confirm.

EDIT: looks like I'm not the 1st one to stumble upon this issue, I missed the [previous comment](https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4576303059) by @Lykos153
