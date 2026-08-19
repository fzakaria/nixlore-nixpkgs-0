From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Wed, 19 Aug 2026 08:25:21 +0000
Message-ID: <456521.c5339504543@nixpkgs.nixlore.dev>
In-Reply-To: <456521@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#issuecomment-5339504543
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `nix-build ci -A manual-nixos` fails on your branch

https://github.com/user-attachments/assets/16675a80-d3ef-4f41-a492-0a86e52f9434
https://github.com/user-attachments/assets/4406e6e6-745f-4cb2-8817-dc089b8eec61

You're missing some redirect identifiers for some of your anchors or it used to be `module-services-pterodactyl-basic-usage` and now it's `module-services-pterodactyl-panel-basic-usage` etc
