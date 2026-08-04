From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] biome: expose json schema over `passthru.jsonschema`
Date: Tue, 04 Aug 2026 20:33:27 +0000
Message-ID: <549232.c5184301883@nixpkgs.nixlore.dev>
In-Reply-To: <549232@nixpkgs.nixlore.dev>
References: <549232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549232#issuecomment-5184301883
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you can already access the schema via `"${pkgs.biome}/share/schema.json"`

I know, but exposing the schema through `passthru` is getting more common and prevents typing a string path. This is just an 'optimization'.
