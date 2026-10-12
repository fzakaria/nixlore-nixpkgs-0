From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electrs: 0.11.0 -> 0.12.0
Date: Mon, 12 Oct 2026 21:00:21 +0000
Message-ID: <573362.rc4252278715@nixpkgs.nixlore.dev>
In-Reply-To: <573362.patch.96b95434417d@nixpkgs.nixlore.dev>
References: <573362@nixpkgs.nixlore.dev> <573362.patch.96b95434417d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573362#discussion_r4252278715
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -289,6 +289,8 @@
>    For more information, [see the project's website](https://www.hyphanet.org/freenet-renamed-to-hyphanet.html).
>    The `freenet` user, group and `/var/lib/freenet` data directory are renamed to `hyphanet` on systems with `system.stateVersion` at `26.11` or newer.
>  
> +- `electrs` has been updated to 0.12.0 introducing new index format. It also uses new bitcoind REST API endpoints (bitcoind>=31). See upstream changelog for details: [0.12.0](https://github.com/romanz/electrs/releases/tag/v0.12.0).

```suggestion
- `electrs` has been updated to 0.12.0 introducing new index format which requires reindexing! It also uses new bitcoind REST API endpoints (bitcoind>=31). See upstream changelog for details: [0.12.0](https://github.com/romanz/electrs/releases/tag/v0.12.0).
```
