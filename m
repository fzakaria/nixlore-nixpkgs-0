From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli-bin: 0.18.4 -> 0.19.4
Date: Sun, 07 Dec 2025 23:44:00 +0000
Message-ID: <468725.r3549722192@nixpkgs.nixlore.dev>
In-Reply-To: <468725@nixpkgs.nixlore.dev>
References: <468725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468725#pullrequestreview-3549722192
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`gemini-cli` fails to invoke `sysctl` on `x86_64-darwin`, which causes `nixpkgs-review` to fail.
This is the same issue as #464246 and #465851, and we haven't received related reports since then.
As this issue keeps recurring, I think we somehow got `sysctl` missing from the runtime dependencies on `x86_64-darwin`.
Anyway, this auto-update PR itself is fine, so I'm approving.

Reviewed-by: ljxfstorm <ljxfstorm@users.noreply.github.com>
