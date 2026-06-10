From: "kristijanhusak" <kristijanhusak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update treesitter org and org-nvim grammars to maintained fork
Date: Wed, 10 Jun 2026 19:46:53 +0000
Message-ID: <530059.c4673843718@nixpkgs.nixlore.dev>
In-Reply-To: <530059@nixpkgs.nixlore.dev>
References: <530059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530059#issuecomment-4673843718
X-GitHub-Login: kristijanhusak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Can you confirm that this is the normal message that should be displayed for when it detects the grammar (but installed from another source)?

It looks fine. By default we expect the parser to be in the same folder as the plugin, but it works even if it's somewhere else.
