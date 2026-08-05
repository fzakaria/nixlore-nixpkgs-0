From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] biome: expose json schema over `passthru.jsonschema`
Date: Wed, 05 Aug 2026 09:20:37 +0000
Message-ID: <549232.c5189974747@nixpkgs.nixlore.dev>
In-Reply-To: <549232@nixpkgs.nixlore.dev>
References: <549232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549232#issuecomment-5189974747
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, if you need to do some manipulation of schemas at build time to make things work offline, I wrote [json-schema-catalog-rs](https://github.com/roberth/json-schema-catalog-rs) to automate that a little bit.
The tool still sucks and it's a bit of a stretch to call it a standard yet, but I would be remiss not to plug it anyway :)
