From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kornia-rs: 0.1.2 -> 0.1.9
Date: Sun, 31 Aug 2025 15:01:38 +0000
Message-ID: <438844.c3240205785@nixpkgs.nixlore.dev>
In-Reply-To: <438844@nixpkgs.nixlore.dev>
References: <438844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438844#issuecomment-3240205785
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM.
> 
> What's the reason for switching from `fetchCargoVendor` to `importCargoLock`?

Unfortunately they stopped vendoring the `Cargo.lock`, so we have no other choice than committing it ourselves in nixpkgs.
