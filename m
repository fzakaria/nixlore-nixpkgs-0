From: "fchaix" <fchaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tooi: init at 0.27.0; textual-fspicker: init at 1.0.0
Date: Fri, 28 Aug 2026 20:09:18 +0000
Message-ID: <557307.c5457258274@nixpkgs.nixlore.dev>
In-Reply-To: <557307@nixpkgs.nixlore.dev>
References: <557307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557307#issuecomment-5457258274
X-GitHub-Login: fchaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries — reverted the changelog for textual-fspicker to `${finalAttrs.version}` (fetchPypi src has no `.tag`). tooi keeps `${finalAttrs.src.tag}` since its src is a fetchFromCodeberg. Both changelog URLs evaluate correctly now.
