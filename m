From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: anytype-heart
Date: Fri, 11 Dec 2026 09:51:46 +0000
Message-ID: <600159.c7616580809@nixpkgs.nixlore.dev>
In-Reply-To: <600159@nixpkgs.nixlore.dev>
References: <600159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600159#issuecomment-7616580809
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've narrowed this down to the zstd update to 1.6.0. Curiously, it only affects stable, unstable is still on 1.5.7. So a possible workaround for now is to use anytype from unstable. I tried bumping anytype-heart to latest (0.51.14), but the issue persists. I think we have to wait for a newer release compatible with zstd 1.6.0.+
