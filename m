From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] tests.pnpm: fix hashes
Date: Tue, 03 Nov 2026 18:17:59 +0000
Message-ID: <582645.c6611955457@nixpkgs.nixlore.dev>
In-Reply-To: <582645@nixpkgs.nixlore.dev>
References: <582645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582645#issuecomment-6611955457
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hashes of all FODs using the pnpm v11+ sqlite index were broken by the sqlite backport. See https://github.com/NixOS/nixpkgs/pull/580769 for a general fix
