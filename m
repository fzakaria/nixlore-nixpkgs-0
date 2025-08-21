From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runner: fix nodeRuntimes option
Date: Thu, 21 Aug 2025 19:16:35 +0000
Message-ID: <435476.r3141986729@nixpkgs.nixlore.dev>
In-Reply-To: <435476@nixpkgs.nixlore.dev>
References: <435476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435476#pullrequestreview-3141986729
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for doing this! However, I'm not sure if we need that check anymore, since the argument has been around for quite some time. It's unlikely that a package without the argument would work with GitHub by now.
