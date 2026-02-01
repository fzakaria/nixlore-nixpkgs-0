From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rqbit: 8.1.1 -> 9.0.0
Date: Sun, 01 Feb 2026 04:14:53 +0000
Message-ID: <485603.c3830339564@nixpkgs.nixlore.dev>
In-Reply-To: <485603@nixpkgs.nixlore.dev>
References: <485603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485603#issuecomment-3830339564
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good to know. 

I cant convert this PR into a draft, only close it, so you will have to do that yourself. But a a few things to keep in mind for when you update for the proper release v9:

1. Breaking changes require a Nixpkgs Release Notes entry for the next upcoming stable version, as shown in the checklist from the PR template
2. There are things that use rqbit, a NixOS module for setting it up as a service and also thee fetchtorrent nix function. There are automated tests for both of these, so when you update this make sure to run them to confirm that the breaking changes dont break either of these things.

When the time comes i will take a proper look and review this fully. 

Until then anyone who wants to use this can use a tool like nixpkgs-patcher to get the PR as if it was merged already, and therefor use the beta version.
