From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] linuxPackages.nvidiaPackages: build each driver in a scope, expose the userspace tools without a kernel
Date: Mon, 19 Oct 2026 11:44:36 +0000
Message-ID: <570177.r5571023796@nixpkgs.nixlore.dev>
In-Reply-To: <570177@nixpkgs.nixlore.dev>
References: <570177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570177#pullrequestreview-5571023796
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I wish it looked this polished when `open` was added. Nothing alarming caught my eyes.

I wonder though if we could have the userspace packages versioned in top-level/by-name, and in this attrset we just point/aliases the exact pairing version.

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
