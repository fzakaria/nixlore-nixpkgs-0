From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-enterprise: remove incorrect inherited meta.position
Date: Mon, 31 Aug 2026 17:22:01 +0000
Message-ID: <545429.c5481923293@nixpkgs.nixlore.dev>
In-Reply-To: <545429@nixpkgs.nixlore.dev>
References: <545429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545429#issuecomment-5481923293
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure `meta.position` still points at the wrong place. It's just that the primary consumer of that no longer looks at it.
