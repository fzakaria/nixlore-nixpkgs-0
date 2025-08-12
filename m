From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: remove `disabled = pythonOlder` where it's matching only removed Python
Date: Tue, 12 Aug 2025 08:40:57 +0000
Message-ID: <426616.c3178330252@nixpkgs.nixlore.dev>
In-Reply-To: <426616@nixpkgs.nixlore.dev>
References: <426616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426616#issuecomment-3178330252
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my perspective, this is certainly worth doing / keeping - but I feel like I lack the knowledge to tell why these conditions are there in the first place. If they are essentially similar to `meta.broken` in that they only concern combinations of in-tree python interpreters and these packages - then they should be removed, if the interpreter version is not there anymore. If there is more to them.. then maybe not. Is there more to them?
