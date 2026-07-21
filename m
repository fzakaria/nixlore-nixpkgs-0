From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi-ffmpeg-codecs: use stdenvNoCC and fix path for aarch64
Date: Tue, 21 Jul 2026 11:58:46 +0000
Message-ID: <544196.c5033660985@nixpkgs.nixlore.dev>
In-Reply-To: <544196@nixpkgs.nixlore.dev>
References: <544196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544196#issuecomment-5033660985
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the build using nix-build -A pkgsCross.aarch64-multiplatform.vivaldi-ffmpeg-codecs. Since I don't have an ARM Linux environment, I couldn't test if it actually runs.
