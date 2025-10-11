From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.bpg_proxmox: init at 0.84.1
Date: Sat, 11 Oct 2025 01:40:04 +0000
Message-ID: <447750.c3392725427@nixpkgs.nixlore.dev>
In-Reply-To: <447750@nixpkgs.nixlore.dev>
References: <447750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447750#issuecomment-3392725427
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit message should be `terraform-providers.bpg_proxmox: init at 0.84.1`.

___

I think with the update script using basename here it won't work correctly, it'll run an update for the other proxmox provider?

https://github.com/NixOS/nixpkgs/blob/cdc6304d61fd823812029b0b3cc398e090448272/pkgs/applications/networking/cluster/terraform-providers/default.nix#L84-L87
