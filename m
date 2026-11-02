From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chalice: 1.33.0 -> 1.34.0
Date: Mon, 02 Nov 2026 21:22:25 +0000
Message-ID: <580471.c6588784288@nixpkgs.nixlore.dev>
In-Reply-To: <580471@nixpkgs.nixlore.dev>
References: <580471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580471#issuecomment-6588784288
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yzhou216 please adjust your nixpkgs-review settings to use sandbox=false for Darwin. This matches what Hydra does. It's required due to differences in the Darwin filesystem, I/O subsystem, permissions model, etc.
