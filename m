From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: remove unnecessary versionAtLeast after postgresql_13 removal
Date: Mon, 17 Nov 2025 11:08:23 +0000
Message-ID: <462544.c3541219069@nixpkgs.nixlore.dev>
In-Reply-To: <462544@nixpkgs.nixlore.dev>
References: <462544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462544#issuecomment-3541219069
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We'll also have a bunch of code in the various extensions in `postgresqlPackages` to remove (mostly in the `meta.broken` conditions, I think).
