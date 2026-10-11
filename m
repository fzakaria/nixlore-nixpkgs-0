From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: enable types doc-comments rendering for the nixpkgs manual
Date: Sun, 11 Oct 2026 21:01:59 +0000
Message-ID: <569842.r5484935646@nixpkgs.nixlore.dev>
In-Reply-To: <569842@nixpkgs.nixlore.dev>
References: <569842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569842#pullrequestreview-5484935646
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems to render fairly well for an initial stub:

Screenshot

https://github.com/user-attachments/assets/4a0a479a-926b-42b2-8133-50ebadd359a5

---

There's already some duplication to be aware of, which the new section only highlights, e.g.:
- [`lib.types.addCheck`](http://127.0.0.1:38377/share/doc/nixpkgs/index.html#function-library-lib.types.addCheck) and [Extending types](https://nixos.org/manual/nixos/stable/#sec-option-types-extending) -> check

---

Deferring moving actual docs from the NixOS manual to nixdoc-comments for another PR seems like a reasonable compromise.

LGTM

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
