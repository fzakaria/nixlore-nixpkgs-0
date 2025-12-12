From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prisma, prisma-engines: 6.18.0 -> 7.0.1
Date: Fri, 12 Dec 2025 18:39:54 +0000
Message-ID: <467188.c3647691032@nixpkgs.nixlore.dev>
In-Reply-To: <467188@nixpkgs.nixlore.dev>
References: <467188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467188#issuecomment-3647691032
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding is that Prisma 7 deprecated environment variables such as ‘PRISMA_SCHEMA_ENGINE_BINARY’ which is used in a few places in nixpkgs to stop prisma trying to download bins at build time.

Does anyone know of the impact of this not being supported any more? Or does the recent rewrite moving from Rust -> Typescript make this a non-issue?
