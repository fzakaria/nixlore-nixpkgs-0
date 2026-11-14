From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] garage: enable on darwin, move to by-name
Date: Sat, 14 Nov 2026 01:04:36 +0000
Message-ID: <585360.r5900254037@nixpkgs.nixlore.dev>
In-Reply-To: <585360@nixpkgs.nixlore.dev>
References: <585360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585360#pullrequestreview-5900254037
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Left two inline suggestions: `garage_2.passthru.tests` needs `isLinux` on Darwin, and `garage_1` as `{ garage_2 }: garage_2.override ...` in `pkgs/by-name` breaks `meta.position` and dependency overrides (making `garage_1` standalone is probably simpler since `1.3.1` is EOL).
