From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gemini-cli{,bin}: disable auto update for real
Date: Fri, 21 Nov 2025 08:19:42 +0000
Message-ID: <463666.c3561926928@nixpkgs.nixlore.dev>
In-Reply-To: <463666@nixpkgs.nixlore.dev>
References: <463666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463666#issuecomment-3561926928
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the previous PR of `gemini-cli-bin`, I've checked the effective settings in the CLI using the `/settings` command. The `Disable Auto Update` setting was changed from `false` to `true`.
If that change was actually ineffective, it indicates it's an upstream issue. I think we should keep the previous `sed` operation and mark the newly added method as a workaround that needs to be removed after upstream resolves it.
