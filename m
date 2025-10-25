From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wv2: fix build with cmake4
Date: Sat, 25 Oct 2025 12:53:19 +0000
Message-ID: <455520.c3446670498@nixpkgs.nixlore.dev>
In-Reply-To: <455520@nixpkgs.nixlore.dev>
References: <455520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455520#issuecomment-3446670498
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `lib.optional stdenv.hostPlatform.isDarwin libiconvReal` to `buildInputs` is enough for it to compile.
