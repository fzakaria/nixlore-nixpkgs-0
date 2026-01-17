From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-container: add --use-host-network option
Date: Sat, 17 Jan 2026 15:25:30 +0000
Message-ID: <447155.c3764012755@nixpkgs.nixlore.dev>
In-Reply-To: <447155@nixpkgs.nixlore.dev>
References: <447155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447155#issuecomment-3764012755
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, forgot to tell you that you need `boot.enableContainers = true;` on your host's config.
