From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: set gl_cv_clean_version_stddef=yes on cygwin
Date: Mon, 08 Dec 2025 15:25:22 +0000
Message-ID: <468206.c3627476707@nixpkgs.nixlore.dev>
In-Reply-To: <468206@nixpkgs.nixlore.dev>
References: <468206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468206#issuecomment-3627476707
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a PR to fix this in `gnugrep`: #469010

It may also be required in other projects, but I was able to rebuild nix without fixing anything else.  Since it's dependent on the gnulib version, and likely to go away with GCC 15, I suppose we don't really need a global fix.
