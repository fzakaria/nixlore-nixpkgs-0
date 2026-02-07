From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyguard: 2.3.3 -> 2.3.4
Date: Sat, 07 Feb 2026 21:02:13 +0000
Message-ID: <488073.c3865458722@nixpkgs.nixlore.dev>
In-Reply-To: <488073@nixpkgs.nixlore.dev>
References: <488073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488073#issuecomment-3865458722
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qzylinra do you know how to fix the build for arm64?

https://mvnrepository.com/artifact/org.jetbrains.compose.desktop/desktop-jvm-linux-arm64/1.11.0-alpha02 exists but it is missing from the `deps.json` and running `$(nix-build -A keyguard.mitmCache.updateScript)` doesn't change `deps.json`.
