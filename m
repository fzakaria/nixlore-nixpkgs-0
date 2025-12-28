From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxHeaders: 6.16.7 -> 6.18
Date: Sun, 28 Dec 2025 17:37:26 +0000
Message-ID: <474777.c3694911415@nixpkgs.nixlore.dev>
In-Reply-To: <474777@nixpkgs.nixlore.dev>
References: <474777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474777#issuecomment-3694911415
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caused `bpftools` build failure (TIL it shares `src` with `linuxHeaders`). Proposed a possible fix as:
- https://github.com/NixOS/nixpkgs/pull/474846
