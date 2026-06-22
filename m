From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] netboxPlugins: migrate to finalAttrs
Date: Mon, 22 Jun 2026 11:42:30 +0000
Message-ID: <529981.c4767879835@nixpkgs.nixlore.dev>
In-Reply-To: <529981@nixpkgs.nixlore.dev>
References: <529981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529981#issuecomment-4767879835
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Afaict, an automatic backport is blocked by at least:

- netbox-bgp and netbox-dns being on different versions for `master` and 26.05
- netbox-custom-objects, netbox-inventory, netbox-config-backup, netbox-data-flows, netbox-lifecycle, netbox-lists and netbox-secrets not (yet) being present in 26.05

The first two are quite easily resolvable by merging the version tags and keeping the current hashes. The other ones can be skipped.

I cannot really tell how any of these changes contain the curl patch though?
