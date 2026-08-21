From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] git-pages-cli: 1.8.2 -> 1.10.1
Date: Fri, 21 Aug 2026 02:36:47 +0000
Message-ID: <554770.c5364507063@nixpkgs.nixlore.dev>
In-Reply-To: <554770@nixpkgs.nixlore.dev>
References: <554770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554770#issuecomment-5364507063
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! :heart: 

The only thing that can be said to be a breaking change is https://codeberg.org/git-pages/git-pages-cli/commit/09175152aca33230a30dff013f684aa807d255cd ("Drop deprecated `Race-Free:` header."), which is described as "We expect that no deployments remain where this is still relevant."
