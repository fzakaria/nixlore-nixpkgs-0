From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: move throws to aliases
Date: Sun, 20 Jul 2025 09:02:41 +0000
Message-ID: <426639.c3094373332@nixpkgs.nixlore.dev>
In-Reply-To: <426639@nixpkgs.nixlore.dev>
References: <426639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426639#issuecomment-3094373332
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They can, they still build with CUDA -- those eval failures should only occur if ROCm support is enabled.

Ah, OK, I see. If we were to keep them, we'd have to either mark them as broken conditionally or do something like #426645 ...

> However, the only consumer of Magma in-tree is PyTorch, and IIRC it only builds with the latest... so I suppose the removal is actually for the best :)

... but dropping them is much easier. I reflected that in the commit message, which is now `..: drop`.
