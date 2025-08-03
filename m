From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql18Packages: fix build or mark as broken
Date: Sun, 03 Aug 2025 16:26:37 +0000
Message-ID: <429371.c3148533236@nixpkgs.nixlore.dev>
In-Reply-To: <429371@nixpkgs.nixlore.dev>
References: <429371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429371#issuecomment-3148533236
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently have not marked *any* extension as broken on PG 18, except when they were broken on PG 17 already. I'd say we can either keep all of them without the broken marker to see where they end up after PG 18 progresses through RCs and the final release - or we mark *all* of them as broken now.

I'm in favor of not marking them broken right now.
