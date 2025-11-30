From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages: discourage in documentation
Date: Sun, 30 Nov 2025 09:03:38 +0000
Message-ID: <466477.rc2573524989@nixpkgs.nixlore.dev>
In-Reply-To: <466477.patch.7bf3aa9d0da4@nixpkgs.nixlore.dev>
References: <466477@nixpkgs.nixlore.dev> <466477.patch.7bf3aa9d0da4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466477#discussion_r2573524989
X-GitHub-Login: GetPsyched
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

These should've been appended to the list of `javascript-tool-specific`. Removing identifiers entirely beats the point of having this setup.
