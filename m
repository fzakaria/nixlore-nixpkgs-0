From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: do not allow lossy silent downgrades
Date: Wed, 25 Nov 2026 21:19:42 +0000
Message-ID: <550497.rc4700997629@nixpkgs.nixlore.dev>
In-Reply-To: <550497.patch.73e297c4a04c@nixpkgs.nixlore.dev>
References: <550497@nixpkgs.nixlore.dev> <550497.patch.73e297c4a04c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550497#discussion_r4700997629
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -115,21 +95,19 @@
>    - The full-text search backend changed from Whoosh to Tantivy. The search index is rebuilt automatically on the first start after upgrading, which can take a while for large document sets.
>    - Some settings changed or were removed (for example, an external database now needs an explicit `PAPERLESS_DBENGINE`); review your `services.paperless.settings` against the migration guide.
>  
> -- `services.alps` has been rewritten, see [upstream repository](https://github.com/migadu/alps) for configuration.
> +- `firefox` no longer defaults to allowing silent downgrades that can lead to loss of important browser state.

(Observation) Strictly speaking, the same is true for librewolf, thunderbird and other derivatives.
