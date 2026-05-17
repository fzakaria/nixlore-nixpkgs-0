From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_martin:_1.4.0_=E2=86=92_1.9.1?=
Date: Sun, 17 May 2026 08:26:13 +0000
Message-ID: <508728.c4469912197@nixpkgs.nixlore.dev>
In-Reply-To: <508728@nixpkgs.nixlore.dev>
References: <508728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508728#issuecomment-4469912197
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm wondering if we shouldn't set `MLN_PRECOMPILE=1`, MLN_CORE_LIBRARY_PATH and MLN_CORE_HEADERS_PATH (by default this version download maplibre-native from the internet when trying to build maplibre-native-rs). This means we write a derivation for maplibre-native.

Thanks, it works now.
