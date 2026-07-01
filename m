From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icu: advance the default to icu78
Date: Wed, 01 Jul 2026 11:54:13 +0000
Message-ID: <520553.c4854321096@nixpkgs.nixlore.dev>
In-Reply-To: <520553@nixpkgs.nixlore.dev>
References: <520553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520553#issuecomment-4854321096
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built a slice of nixpkgs with this commit (cherry-picked as 88f2acc5177dda1dc768ec8148f3bf204b191dd1) and observed no problems.

The package set I tested was building a VM with nextcloud and onlyoffice (with some changes, d44bad736d852c28541528ee94c3ae61c3f11bfb). That successfully built, and allowed me to load, edit, and save a docx file from the web UI. That might not be a very in-depth test of the unicode functionality specifically, but should at least have touched quite some icu code paths.
