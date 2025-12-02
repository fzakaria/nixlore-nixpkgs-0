From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages: discourage in documentation
Date: Tue, 02 Dec 2025 04:55:58 +0000
Message-ID: <466477.rc2579580432@nixpkgs.nixlore.dev>
In-Reply-To: <466477.rc2573524989@nixpkgs.nixlore.dev>
References: <466477@nixpkgs.nixlore.dev> <466477.rc2573524989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466477#discussion_r2579580432
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/redirects.json b/doc/redirects.json
> @@ -3425,15 +3425,6 @@
> [...]
> -    "index.html#javascript-packages-nixpkgs"
> -  ],
> -  "javascript-adding-or-updating-packages": [
> -    "index.html#javascript-adding-or-updating-packages"
> -  ],
> -  "javascript-git-error": [
> -    "index.html#javascript-git-error"
> -  ],

A redirect has a semantic of "some content used to live here and now lives somewhere else." Ideally, we'd be able to redirect to READMEs that live in the repository, but that isn't a thing. (yet?)
