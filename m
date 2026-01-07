From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] treewide: prepare Rust packages for structuredAttrs by fixing checkFlags
Date: Wed, 07 Jan 2026 20:21:48 +0000
Message-ID: <472429.c3720632950@nixpkgs.nixlore.dev>
In-Reply-To: <472429@nixpkgs.nixlore.dev>
References: <472429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472429#issuecomment-3720632950
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolved merge conflict on roc and succesfully built it (without forcing `structuredAttrs`).
Technically I don't suppose those test flags needed to be touched since they don't go via `checkFlags`, but it doesn't harm and it helps with future grepping...
