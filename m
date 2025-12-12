From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Fri, 12 Dec 2025 19:40:23 +0000
Message-ID: <452275.c3647893246@nixpkgs.nixlore.dev>
In-Reply-To: <452275@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#issuecomment-3647893246
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still have to look in detail at that PR but what you are suggesting here is to import and use the packages set with the grammars provided by that PR overriding all the versions with the one declared by helix upstream, right? 

Yes. same for nvim-treesitter. Most of the time overriding src should be enough. We can't rule manual overriding here and there but that should be the exception.
