From: "sheevy" <sheevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] siomon: init at 0.2.2
Date: Wed, 18 Mar 2026 17:45:15 +0000
Message-ID: <501034.c4084433817@nixpkgs.nixlore.dev>
In-Reply-To: <501034@nixpkgs.nixlore.dev>
References: <501034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501034#issuecomment-4084433817
X-GitHub-Login: sheevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nice. it worked.  I also updated from `0.2.1` to `0.2.2`

```bash
> nix-shell maintainers/scripts/update.nix --argstr package siomon
this derivation will be built:
  /nix/store/g5csi90d25saq3pbsjm90z7h3mrdgvk7-packages.json.drv
building '/nix/store/g5csi90d25saq3pbsjm90z7h3mrdgvk7-packages.json.drv'...

Going to be running update for following packages:
 - siomon-0.2.1

Press Enter key to continue...

Running update for:
Enqueuing group of 1 packages
 - siomon-0.2.1: UPDATING ...
 - siomon-0.2.1: DONE.

Packages updated!
```
