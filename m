From: "quinnputer" <quinnputer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lolcode: 0.11.2 -> 1.3
Date: Wed, 02 Dec 2026 16:16:30 +0000
Message-ID: <596217.c7351702649@nixpkgs.nixlore.dev>
In-Reply-To: <596217@nixpkgs.nixlore.dev>
References: <596217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596217#issuecomment-7351702649
X-GitHub-Login: quinnputer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made the changes you requested. Also got rid of the cmake patch since it's not needed anymore for this version.

The version now prints `v0.10.5` which seems to be a [mistake in the code](https://github.com/justinmeza/lci/blob/v1.3/main.c#L154). Do we do anything about this or just leave it as is?
