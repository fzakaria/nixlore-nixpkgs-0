From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia: `nova_core` can cause boot loop
Date: Tue, 23 Dec 2025 15:39:17 +0000
Message-ID: <473350.c3687076100@nixpkgs.nixlore.dev>
In-Reply-To: <473350@nixpkgs.nixlore.dev>
References: <473350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473350#issuecomment-3687076100
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can probably omit nouveau

yes, since it's already blacklisted by default : https://github.com/NixOS/nixpkgs/blob/9ca21a51d427fc1dd783ed093f0e2b9075989173/nixos/modules/hardware/video/nvidia.nix#L352
