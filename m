From: "Sulroy" <Sulroy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ddccontrol-db: 20260922 -> 20260928
Date: Wed, 30 Sep 2026 18:09:57 +0000
Message-ID: <568517.c5916977983@nixpkgs.nixlore.dev>
In-Reply-To: <568517@nixpkgs.nixlore.dev>
References: <568517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568517#issuecomment-5916977983
X-GitHub-Login: Sulroy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had some hiccups as I fumbled the base and target branch of the PR at first, but CI is green.

Thanks for the commit format hints and suggestions @doronbehar 
To point a question asked in the initial PR message, I see no reason for preferring to manually update the ddccontrol-dbgen rev over dynamically reading it from ddccontrol-db/.ci/ddccontrol-dbgen.rev. Are both choices possible or is one frowned upon?
