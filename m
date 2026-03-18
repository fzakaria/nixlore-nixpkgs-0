From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Wed, 18 Mar 2026 05:05:10 +0000
Message-ID: <500271.c4079712559@nixpkgs.nixlore.dev>
In-Reply-To: <500271@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#issuecomment-4079712559
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For reference, this is what we do in nixos-mailserver:
> 
> [...]

Sidenote: that cipher list needs at least also ECDHE-RSA-AES256-GCM-SHA384 to work with macOS Mail.app. Though iOS works fine without. (Boooo!)
