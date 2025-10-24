From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cegui: fix build with cmake 4
Date: Fri, 24 Oct 2025 13:32:45 +0000
Message-ID: <455100.c3443186169@nixpkgs.nixlore.dev>
In-Reply-To: <455100@nixpkgs.nixlore.dev>
References: <455100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455100#issuecomment-3443186169
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not an expert either but it mostly looks fine for me.
If you compare with https://github.com/cegui/cegui that is 650 commits ahead of the fork used in this package you will see most of those changes were applied.

Updating to unstable using cegui/cegui introduced new errors with packages that need this so unless someone more experienced have anything against it or have suggestions for patch, I'd say this patch is okay.

I was able to build `opendungeons` with this fix for cegui.
