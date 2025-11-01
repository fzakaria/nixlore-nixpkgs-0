From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paperless: Can't run paperless-manage document_importer due to paperless user not being a member of redis-paperless group
Date: Sat, 01 Nov 2025 12:25:22 +0000
Message-ID: <457512.c3476338257@nixpkgs.nixlore.dev>
In-Reply-To: <457512@nixpkgs.nixlore.dev>
References: <457512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457512#issuecomment-3476338257
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing of significance changed in the module between those commits, so probably some change in paperless itself caused this.

I will open a PR to just give the paperless user the redis-paperless group.
