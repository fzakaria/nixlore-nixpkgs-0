From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu-studio: mark license as agpl3Plus + unfree
Date: Sat, 04 Jul 2026 07:33:24 +0000
Message-ID: <521817.c4881147957@nixpkgs.nixlore.dev>
In-Reply-To: <521817@nixpkgs.nixlore.dev>
References: <521817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521817#issuecomment-4881147957
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does the package actually work for any NixOS users? https://discourse.nixos.org/t/bambu-studio-any-working-method/62272/28

If you do not log in (or, I presume, connect to printers) then it does. I think, ideally, we’d want the functionality provided by the “plugins” gated at the expression level, then this could be used to only add `unfree` when this functionality is enabled, right?
