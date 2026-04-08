From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: fix aarch64-linux build failure
Date: Wed, 08 Apr 2026 15:55:38 +0000
Message-ID: <506893.c4207611569@nixpkgs.nixlore.dev>
In-Reply-To: <506893@nixpkgs.nixlore.dev>
References: <506893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506893#issuecomment-4207611569
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, but in this case, where rebuilds are minimal anyway, there's no need to do that.  It can just be made unconditional from the outset.  A few hundred rebuilds is nothing.
