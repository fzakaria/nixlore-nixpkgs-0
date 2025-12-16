From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm: refactor fetchDeps and configHook to top-level attributes
Date: Tue, 16 Dec 2025 15:20:32 +0000
Message-ID: <469437.c3661089598@nixpkgs.nixlore.dev>
In-Reply-To: <469437@nixpkgs.nixlore.dev>
References: <469437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469437#issuecomment-3661089598
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer doing it in this PR, but splitting it to a new one is good too.

My reasoning is package maintainers don't have to meet/learn the overriding interface that would be changed in a few days (if we split it up). Overall it will cause slightly less rebuilds, those 19 packages will be only rebuilt once.
