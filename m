From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gemini-cli-bin: include node-pty
Date: Mon, 09 Mar 2026 12:20:19 +0000
Message-ID: <494135.c4023364581@nixpkgs.nixlore.dev>
In-Reply-To: <494135@nixpkgs.nixlore.dev>
References: <494135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494135#issuecomment-4023364581
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late response.

According to https://github.com/NixOS/nixpkgs/pull/493475#issuecomment-3962734413, this issue can be resolved by patching `package.json` before the bundle build. It would be difficult to resolve this within the `gemini-cli-bin` package itself, as it uses the upstream release as-is.

We can look forward to the bundle-build version of the `gemini-cli` package instead.

In the meantime, would you mind reporting this issue upstream? The root cause seems to be in the upstream-generated `gemini.js`.
