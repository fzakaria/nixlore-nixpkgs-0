From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeipa: Add support for subUIDs and subGIDs
Date: Fri, 27 Feb 2026 17:20:50 +0000
Message-ID: <492892.c3974114266@nixpkgs.nixlore.dev>
In-Reply-To: <492892@nixpkgs.nixlore.dev>
References: <492892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492892#issuecomment-3974114266
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the only incomplete checks are ones for x86_64-darwin and aarch64-darwin, which can't possibly be relevant to this PR ... should we bypass those and merge anyway?
