From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icestudio: 0.12-unstable-2025-03-08 -> 0.12-unstable-2025-08-03
Date: Mon, 04 Aug 2025 14:50:21 +0000
Message-ID: <430682.c3151107326@nixpkgs.nixlore.dev>
In-Reply-To: <430682@nixpkgs.nixlore.dev>
References: <430682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430682#issuecomment-3151107326
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The software itself supports AArch64, and the platform incompatibility isn't in the `icestudio` package itself, so I think it should stay as-is.

https://github.com/user-attachments/assets/e42b89ee-83a6-4219-a35f-4ae8270c4c23

If `nwjs` ever gets expanded to support aarch64, then this will either Just Work :tm: and everyone's happy, or it'll fail loudly and draw our attention for a fix.
