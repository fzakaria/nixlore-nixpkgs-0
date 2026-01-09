From: "LongDarkTunnel" <LongDarkTunnel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: distrobox: `distrobox create` behaves differently from `distrobox-create`
Date: Fri, 09 Jan 2026 06:26:15 +0000
Message-ID: <478154.c3727401966@nixpkgs.nixlore.dev>
In-Reply-To: <478154@nixpkgs.nixlore.dev>
References: <478154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478154#issuecomment-3727401966
X-GitHub-Login: LongDarkTunnel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Digging a bit further, I found a relevent [issue](https://github.com/89luca89/distrobox/issues/315) from upstream project.

Note that it doesn't detract from the fact that this issue here needs fixing. Upstream proposal is about finding a generic solution for potentially unstable installation path, while this issue tries to work around the broken `$0` manipulation in `wrapProgram`, so that previous [effort](https://github.com/NixOS/nixpkgs/pull/268800) would continue to work.
