From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/types: move lib.types to nixpkgs manual
Date: Mon, 12 Oct 2026 11:18:33 +0000
Message-ID: <572481.c6123201948@nixpkgs.nixlore.dev>
In-Reply-To: <572481@nixpkgs.nixlore.dev>
References: <572481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572481#issuecomment-6123201948
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume there's no way for the NixOS docs to redirect to the Nixpkgs docs, when we move content from one to the other? 

Not afaik. Every redirects only checks and maps within its own source. And every source is one coherent encapsulated closure. We could maybe introduce foreign redirects, but this would require to check both manuals together in one run; Otherwise we cannot really check if the target removed in one place exists in the other.
