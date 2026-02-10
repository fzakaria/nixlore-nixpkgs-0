From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/relase-cuda.nix: drop 'variant' argument
Date: Tue, 10 Feb 2026 14:32:02 +0000
Message-ID: <460680.c3878004758@nixpkgs.nixlore.dev>
In-Reply-To: <460680@nixpkgs.nixlore.dev>
References: <460680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460680#issuecomment-3878004758
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, missed this one. Ack on dropping ROCm variant from the perspective of we're not as far as I know using this and I don't want to block improvements. ROCm builds are currently handled on hydra as part of the main release jobset.
