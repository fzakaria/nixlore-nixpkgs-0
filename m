From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromSavannah: update url
Date: Sun, 20 Jul 2025 22:34:30 +0000
Message-ID: <427024.c3094834560@nixpkgs.nixlore.dev>
In-Reply-To: <427024@nixpkgs.nixlore.dev>
References: <427024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427024#issuecomment-3094834560
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonhermansen

Looking at the naive grep output of `git.savannah.gnu.org` a lot of Savannah projects are fetched using a mirror `mirror://gnu/${pname}/${pname}-${version}.tar.xz";` which seems suspiciously https://github.com/NixOS/nixpkgs/pull/409110 shaped. But some are not. I'll look into submitting another PR to replace the non-mirror ones that use `fetchGit`  or are Emacs.
