From: "milomc123" <milomc123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mochi: 1.18.11 -> 1.20.5
Date: Fri, 19 Dec 2025 13:16:05 +0000
Message-ID: <471687.c3675053432@nixpkgs.nixlore.dev>
In-Reply-To: <471687@nixpkgs.nixlore.dev>
References: <471687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471687#issuecomment-3675053432
X-GitHub-Login: milomc123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fvj Since the package currently only fetches the x86_64 binary for both linux and MacOS, I believe the correct `meta.platform` value would be `[ "x86_64-linux" "x86_64-darwin" ];`.

In order to mark the application as `aarch64-darwin`, I think you would have to package the aarch64 verison of this application too (available from `https://download.mochi.cards/releases/Mochi-{$version}-arm64.dmg`). However I am not too familiar with packaging for MacOS so maybe someone else can weigh in.
