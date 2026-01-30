From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qui: 1.12.0 -> 1.13.1
Date: Fri, 30 Jan 2026 11:39:19 +0000
Message-ID: <485159.c3823263002@nixpkgs.nixlore.dev>
In-Reply-To: <485159@nixpkgs.nixlore.dev>
References: <485159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485159#issuecomment-3823263002
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently Darwin tests require local networking. I'm going to try adding `__darwinAllowLocalNetworking`, otherwise I'd simply disable the tests on Darwin.
