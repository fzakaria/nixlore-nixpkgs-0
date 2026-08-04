From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] perlPackages.{Gtk2, various}: drop
Date: Tue, 04 Aug 2026 02:00:13 +0000
Message-ID: <545140.r4849936013@nixpkgs.nixlore.dev>
In-Reply-To: <545140@nixpkgs.nixlore.dev>
References: <545140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545140#pullrequestreview-4849936013
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lgtm. all of these being bindings for packages we're removing makes this very useful, and this unblocks several other drops.

might be worth it to add a reason for the drop like `'GooCanvas' has been removed as it depended on the deprecated GTK 2 engine` to the alias to give a little more information if someone encounters this? but not a huge deal

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
