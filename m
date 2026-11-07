From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fceux: 2.6.6-unstable-2026-05-30 -> 2.7.0
Date: Sat, 07 Nov 2026 22:14:18 +0000
Message-ID: <572743.c6713719180@nixpkgs.nixlore.dev>
In-Reply-To: <572743@nixpkgs.nixlore.dev>
References: <572743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572743#issuecomment-6713719180
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Look like upstream hash changed a bit (or maybe these were last-minute PR changes?). Fails to build on hydra now. Proposed hash fix as:
- https://github.com/NixOS/nixpkgs/pull/584718
