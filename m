From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli-bin: 0.16.0 -> 0.17.1
Date: Sun, 23 Nov 2025 12:44:14 +0000
Message-ID: <464246.r3497729900@nixpkgs.nixlore.dev>
In-Reply-To: <464246@nixpkgs.nixlore.dev>
References: <464246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464246#pullrequestreview-3497729900
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It appears that `gemini-cli` fails to invoke `sysctl` on `x86_64-darwin`, which then leads to a failure in `nixpkgs-review`.
However, I believe this is unrelated to `gemini-cli` itself, and I will proceed with approving this PR.

Reviewed-by: ljxfstorm <ljxfstorm@users.noreply.github.com>
