From: "ConnorNelson" <ConnorNelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] z3: 5.1.0 -> 5.3.2
Date: Mon, 02 Nov 2026 17:39:04 +0000
Message-ID: <579961.c6583972793@nixpkgs.nixlore.dev>
In-Reply-To: <579961@nixpkgs.nixlore.dev>
References: <579961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579961#issuecomment-6583972793
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We probably should [...] replace the seds with substituteInPlace if it's not looking for a regex.

Regarding the `substituteInPlace` vs `sed`, the former doesn't work well because we only want to remove the dependency from `[build-system]`.
