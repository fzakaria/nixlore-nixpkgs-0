From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otb: 10.0-unstable-2025-12-11 -> 10.0.0-rc1
Date: Fri, 16 Oct 2026 21:38:16 +0000
Message-ID: <574517.c6225190036@nixpkgs.nixlore.dev>
In-Reply-To: <574517@nixpkgs.nixlore.dev>
References: <574517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574517#issuecomment-6225190036
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure about this. That sounds like a ~breaking change, right?

That's correct. 

However thinking about this now, maybe I'll enable them in this PR rather than separate PR. Initially I thought of doing it separate because I wanted to make sure first the core-module builds fine (easier option), but I haven't investigate much regarding all the changes that needs to be done to keep those non-core modules, let me do that.
