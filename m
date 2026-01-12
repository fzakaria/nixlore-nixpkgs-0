From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gemini-cli-bin: 0.22.5 -> 0.24.4 and use `ripgrep` from nixpkgs
Date: Mon, 12 Jan 2026 12:03:36 +0000
Message-ID: <479314.c3738232861@nixpkgs.nixlore.dev>
In-Reply-To: <479314@nixpkgs.nixlore.dev>
References: <479314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479314#issuecomment-3738232861
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The install check for `gemini-cli-bin` on `x86_64-darwin` has been failing in `nixpkgs-review` since 2025-11-23 due to a `sysctl` invocation error.
I will proceed with this PR for now and would appreciate any help in identifying a fix for this issue.
