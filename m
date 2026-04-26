From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limine: 11.4.1 -> 12.0.2, nixos/limine: update
Date: Sun, 26 Apr 2026 04:30:18 +0000
Message-ID: <513561.c4321253562@nixpkgs.nixlore.dev>
In-Reply-To: <513561@nixpkgs.nixlore.dev>
References: <513561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513561#issuecomment-4321253562
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently we always enroll checksum for config files, so it's impossible to `enableEditor` as it's enforced by Limine.  If we add a `enrollConfigChecksum` option and set it to `false`, then we could allow `enableEditor`, but it could weaken Secure Boot.
