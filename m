From: "DenzoNL" <DenzoNL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azahar: Fix packaging issues on MacOS
Date: Mon, 23 Mar 2026 12:48:42 +0000
Message-ID: <502181.c4110371737@nixpkgs.nixlore.dev>
In-Reply-To: <502181@nixpkgs.nixlore.dev>
References: <502181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502181#issuecomment-4110371737
X-GitHub-Login: DenzoNL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Funnily enough I was working on the same thing last night as the MDM policy on my MacBook doesn't allow the upstream Azahar binary but I can install and run stuff from nixpkgs without issues. 

Just tested this derivation and it now starts up correctly. But like the PR author says, ROMs don't boot up yet due to upstream issues with MoltenVK
