From: "wuyoli" <wuyoli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: Fix rebuild when `compressStep = false`
Date: Thu, 11 Jun 2026 15:11:36 +0000
Message-ID: <523928.c4682047165@nixpkgs.nixlore.dev>
In-Reply-To: <523928@nixpkgs.nixlore.dev>
References: <523928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523928#issuecomment-4682047165
X-GitHub-Login: wuyoli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested this after rebase on current nixpkgs.
- Kicad and kicad-cli still work without problems
- I didn't have to rebuild kicad-base, even after setting compressStep=false
