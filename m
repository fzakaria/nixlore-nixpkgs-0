From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.fetchCargoVendor: try all manifests until one succeeds, zed-editor: 0.204.5 -> 0.206.7
Date: Wed, 08 Oct 2025 18:29:22 +0000
Message-ID: <449845.c3382741625@nixpkgs.nixlore.dev>
In-Reply-To: <449845@nixpkgs.nixlore.dev>
References: <449845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449845#issuecomment-3382741625
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it would have to occur after fetchCargoVendor staging but before the final output

Can we add a variable to execute a script at this exact time? And when null not change a thing.
