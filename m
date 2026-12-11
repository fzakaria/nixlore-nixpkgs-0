From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.thunderbird: init
Date: Fri, 11 Dec 2026 08:25:20 +0000
Message-ID: <596874.c7614549744@nixpkgs.nixlore.dev>
In-Reply-To: <596874@nixpkgs.nixlore.dev>
References: <596874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596874#issuecomment-7614549744
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can, I suppose, though I'm not sure it will help really.  I always try to start using a new version myself before merging it.

We should inherit it in a way that the update bot runs it at least?  (and perhaps add .meta.maintainers to the test, too)
