From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [25.11] pnpm: refactor fetchDeps and configHook to top-level attributes
Date: Thu, 18 Dec 2025 13:42:39 +0000
Message-ID: <472017.r3593072516@nixpkgs.nixlore.dev>
In-Reply-To: <472017@nixpkgs.nixlore.dev>
References: <472017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472017#pullrequestreview-3593072516
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The treewides and package fixes will not be backported here.

What's the reason for skipping treewides? I think that would make backporting individual packages harder. If the emphasis is on *here*, do you plan to do that in a follow up PR?
