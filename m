From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspellDicts.de_{DE,AT,CH}: switch source from j3e to LibreOffice
Date: Sun, 29 Nov 2026 00:42:04 +0000
Message-ID: <594283.r6100674444@nixpkgs.nixlore.dev>
In-Reply-To: <594283@nixpkgs.nixlore.dev>
References: <594283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594283#pullrequestreview-6100674444
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

These changes looks okay, one small comment.

The definition of the licenses should be updated to align with current guidance.

The [upstream readme](https://github.com/LibreOffice/dictionaries/blob/79195b017e6d70151337856c59e7d13d311d6630/de/README_de_DE_frami.txt) notes that:
> Das Wörterbuch und alle enthaltenen Wortlisten sind lizenziert unter der GNU GPL, Version 2 oder 3.

As per the [Nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#sec-meta-license-multiple):
> If the package is covered under multiple licenses, use license operators to produce compound licenses. These operators model the structure of SPDX license expressions, and their semantics are defined in the [SPDX specification](https://spdx.github.io/spdx-spec/v3.0.1/annexes/spdx-license-expressions/).

> If the user is able to choose between two or more licenses, use `OR`.

Also see [this](https://discourse.nixos.org/t/compound-licenses/78532) discussion on the NixOS discourse on the same topic.
