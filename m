From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: set pname
Date: Fri, 06 Feb 2026 19:22:46 +0000
Message-ID: <486378.c3862171543@nixpkgs.nixlore.dev>
In-Reply-To: <486378@nixpkgs.nixlore.dev>
References: <486378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486378#issuecomment-3862171543
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I mean, the guideline is to make sure you're not putting random stuff in there, right? But now we have a package with `php` as pname already and something that's a wrapper around it. In other words, I'd like to know if this has any other consequences.

If we have it set to `php` it can easily be matched on sites like https://repology.org/ to other packages; in this case, it should not have any other effects as `name` is also set; otherwise, it would also have changed the drv name.
