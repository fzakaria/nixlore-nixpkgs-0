From: "LashaKamadadze" <LashaKamadadze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sable-next-unwrapped, sable-next: init at 26.12.2
Date: Fri, 23 Oct 2026 18:38:53 +0000
Message-ID: <577286.c6372141303@nixpkgs.nixlore.dev>
In-Reply-To: <577286@nixpkgs.nixlore.dev>
References: <577286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577286#issuecomment-6372141303
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cleaned up a few lines that turned out to be no-ops (the output is identical). One I couldn't check on Linux: `__darwinAllowLocalNetworking = true;`, which came over from `sable-unwrapped`. Could you check on macOS whether `sable-next-unwrapped` still builds without it? If it does, I'd drop it.
