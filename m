From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] gtk-doc: 1.35.1 -> 1.36.1
Date: Sun, 09 Aug 2026 11:20:20 +0000
Message-ID: <550581.c5231237986@nixpkgs.nixlore.dev>
In-Reply-To: <550581@nixpkgs.nixlore.dev>
References: <550581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550581#issuecomment-5231237986
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the diff, I'm not so sure anymore if this is OK to backport, given the removal of `passthru.respect_xml_catalog_files_var_patch`.

cc @theCapypara
