From: "Ovyerus" <Ovyerus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: 25.9.0 -> 25.11.0
Date: Tue, 04 Nov 2025 23:54:33 +0000
Message-ID: <448102.c3488467393@nixpkgs.nixlore.dev>
In-Reply-To: <448102@nixpkgs.nixlore.dev>
References: <448102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448102#issuecomment-3488467393
X-GitHub-Login: Ovyerus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok yeah I did have sandbox unconfigured so it was disabled. Now it's failing to build better-sqlite3 with `gyp: No Xcode or CLT version detected!` even with the cctools or adding `apple-sdk`.
