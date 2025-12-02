From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages: discourage in documentation
Date: Tue, 02 Dec 2025 05:56:48 +0000
Message-ID: <466477.rc2579682314@nixpkgs.nixlore.dev>
In-Reply-To: <466477.rc2573524989@nixpkgs.nixlore.dev>
References: <466477@nixpkgs.nixlore.dev> <466477.rc2573524989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466477#discussion_r2579682314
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

It's designed with these situations in mind:
- Heading was renamed without moving the content
- Content moved with little to no modification elsewhere
- Content removed and users are urged to use a shiny new thing
- Content removed without a replacement (now points to release notes entry)

READMEs within the repository with docs is something nixpkgs moved off of, right? Which is why the current system doesn't support redirecting to it without plans to do it in the future. It would also be a significant technical effort to accomplish that.
