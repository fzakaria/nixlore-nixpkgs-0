From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] root: fix Darwin build
Date: Tue, 02 Jun 2026 18:17:42 +0000
Message-ID: <525657.c4605742863@nixpkgs.nixlore.dev>
In-Reply-To: <525657@nixpkgs.nixlore.dev>
References: <525657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525657#issuecomment-4605742863
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the confusion. I replaced the earlier manual backport of #525530 with a proper git cherry-pick -x from upstream. The conflicts were caused by issues in my local repository state.
