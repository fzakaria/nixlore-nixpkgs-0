From: "viluon" <viluon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: 2025.3 -> 2026.1.1
Date: Fri, 03 Apr 2026 23:21:23 +0000
Message-ID: <506422.c4185582744@nixpkgs.nixlore.dev>
In-Reply-To: <506422@nixpkgs.nixlore.dev>
References: <506422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506422#issuecomment-4185582744
X-GitHub-Login: viluon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@theCapypara AFAIK, JetBrains products do not follow semantic versioning. The change from 2025.3 to 2026.1 is roughly equally significant to the change from 2025.2 to 2025.3. They reportedly wanted to

> …_move away from the one-major-release-per-year model and \[sic] focus instead on continuously delivering value independent of versioning._…
> 
> ~ [JetBrains Toolbox – Release and Versioning Changes](https://blog.jetbrains.com/blog/2016/03/09/jetbrains-toolbox-release-and-versioning-changes/)

I don't think intra-year JetBrains releases avoid breaking changes in any meaningful way, so I think an update for 25.11 is appropriate.
