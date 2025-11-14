From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: fix tailscale up when using extraSetFlags
Date: Fri, 14 Nov 2025 18:50:59 +0000
Message-ID: <461429.c3534126626@nixpkgs.nixlore.dev>
In-Reply-To: <461429@nixpkgs.nixlore.dev>
References: <461429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461429#issuecomment-3534126626
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might be missing something, but wouldn't it make sense to also deprecate/remove the `extraUpFlags` at this point and direct users to use `extraSetFlags` instead, as they will only be applied if tailscale is in `NeedsLogin`. So if one changes the `extraUpFlags` they will only be applied after manually running `tailscale logout` and executing the activation script again.
