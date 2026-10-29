From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [backport release-26.05] python3Packages.fpdf2: 2.8.5 -> 2.8.9
Date: Thu, 29 Oct 2026 05:24:14 +0000
Message-ID: <578038.c6488741044@nixpkgs.nixlore.dev>
In-Reply-To: <578038@nixpkgs.nixlore.dev>
References: <578038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578038#issuecomment-6488741044
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Post-merge Hydra on release-26.05 went red for this package with Pillow 13 (hash mismatch in `test_image_with_explicit_dimensions`). Tracked in #580380.
