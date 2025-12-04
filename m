From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.gnocchiclient: init at 7.2.0
Date: Thu, 04 Dec 2025 21:01:12 +0000
Message-ID: <466847.c3614304280@nixpkgs.nixlore.dev>
In-Reply-To: <466847@nixpkgs.nixlore.dev>
References: <466847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466847#issuecomment-3614304280
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out the testsuite rely on tox, which uses pifpaf to spawn temporary databases, perform actions like cloning Git repositories, and more. 
The tests also depend on environment variables to determine executable paths.

I’m marking this PR as WIP, as I’ll need to package the entire Gnocchi database before I can run the client tests.

Sorry for noticing this issue only after opening the MR. I hadn’t fully understood what the test suite was doing
