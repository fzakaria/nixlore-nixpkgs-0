From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Thu, 20 Aug 2026 04:18:35 +0000
Message-ID: <550095.c5351301555@nixpkgs.nixlore.dev>
In-Reply-To: <550095@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#issuecomment-5351301555
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR is to big and does to many things. Please split it up into smaller things, preferable one or two at the time and then I can look at them and merge them one by one.

@SuperSandro2000 Thanks for the feedback — you're right, this PR still bundles too much. Here's my plan to split it into smaller, independent PRs:

1. This PR → reduced to just services.comfyui.models (declarative model fetching and symlinking).
2. services.comfyui.extraPackages + dropping withManager → separate PR.
3. services.comfyui.acceleration → will follow once NixOS/nixpkgs#553299 is resolved.
4. Declarative custom nodes → separate PR, after the above.

I'll submit them one at a time so you can review and merge them individually. The first two should be ready this week.
