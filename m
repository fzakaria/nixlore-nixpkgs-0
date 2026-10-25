From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 2.1.1 -> 2.1.4
Date: Sun, 25 Oct 2026 20:07:17 +0000
Message-ID: <578933.c6402545402@nixpkgs.nixlore.dev>
In-Reply-To: <578933@nixpkgs.nixlore.dev>
References: <578933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578933#issuecomment-6402545402
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a hash mismatch in `models-dev`. Sometimes they have multiple directories with different casing (in this case `qwen` and `Qwen`) which results in a hash mismatch between case-sensitive and case-insensitive file systems (Linux and macOS, resp.). I need to fix that upstream first (https://github.com/anomalyco/models.dev/pull/11492 follow-up nixpkgs PR https://github.com/NixOS/nixpkgs/pull/578960).
