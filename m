From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli-bin: 0.17.1 -> 0.18.4
Date: Fri, 28 Nov 2025 09:03:48 +0000
Message-ID: <465851.c3588455500@nixpkgs.nixlore.dev>
In-Reply-To: <465851@nixpkgs.nixlore.dev>
References: <465851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465851#issuecomment-3588455500
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that `gemini-cli` fails to invoke `sysctl` on `x86_64-darwin`, which then leads to a failure in `nixpkgs-review`. This seems to be the same as #464246, and we haven't received new issues about this failure since then.
I believe this is unrelated to `gemini-cli` itself, and I will proceed with this PR.
