From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mole-cleaner: init at 1.21.0
Date: Sun, 15 Feb 2026 11:31:16 +0000
Message-ID: <480523.c3904259876@nixpkgs.nixlore.dev>
In-Reply-To: <480523@nixpkgs.nixlore.dev>
References: <480523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480523#issuecomment-3904259876
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be a bug with `mo purge` where the macOS `find` command seems to be crashing it on my machines: https://github.com/tw93/Mole/issues/455

Let's install `fd` as a dependency to Mole as it seems to be working when it's available. That way this derivation will also be relying less on built-in system binaries. `fd` is supposedly also faster.

https://github.com/user-attachments/assets/2cf5cd7e-9f56-4e7c-b458-c817d622ec8a
