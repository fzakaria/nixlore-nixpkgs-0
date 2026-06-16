From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/netbox: uplift
Date: Tue, 16 Jun 2026 21:01:13 +0000
Message-ID: <531455.r4510194733@nixpkgs.nixlore.dev>
In-Reply-To: <531455@nixpkgs.nixlore.dev>
References: <531455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531455#pullrequestreview-4510194733
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks a lot for this, lots of much needed improvements.

I'm having trouble understanding your "fix extra config merging" commit, how is the secret management code never applied? I checked the `configuration.py` generated from the `netbox_4_5` test, and it does load the secrets.

Could you write a summary of your changes in the NixOS release notes (including the change that NetBox now listens on a UNIX socket by default)? I think folks would be happy to be notified of the changes.

There is a typo in your commit: `nixos/nextcloud: allow opt-out from local postgres and redis`
The scope should be `nixos/netbox: ...`.

Otherwise, I quite the changes you're bringing.
