From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [Backport release-25.11] dotnet: january 2026 releases #479908
Date: Thu, 15 Jan 2026 15:59:28 +0000
Message-ID: <480189.c3755563610@nixpkgs.nixlore.dev>
In-Reply-To: <480189@nixpkgs.nixlore.dev>
References: <480189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480189#issuecomment-3755563610
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Were new roslyn analyzers added or enabled as part of this monthly patch?

I'm not sure, but even fixing a bug in an analyser could cause a problem like this, so that build config is probably too strict.
