From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxglove-studio: remove hydraPlatforms to fix the merge bot
Date: Thu, 22 Oct 2026 11:09:29 +0000
Message-ID: <576723.c6339282357@nixpkgs.nixlore.dev>
In-Reply-To: <576723@nixpkgs.nixlore.dev>
References: <576723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576723#issuecomment-6339282357
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it being `unfree` will make it not build on hydra anyway, but that is unrelated to the merge bot. The merge bot should allow merging bumps to unfree packages.

But since this is already `unfree`, the hydraPlatforms is a no-op anyway. LGTM
