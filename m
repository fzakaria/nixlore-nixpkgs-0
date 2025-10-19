From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: pURL implementation - fix checkMeta
Date: Sun, 19 Oct 2025 13:00:57 +0000
Message-ID: <453291.c3419649759@nixpkgs.nixlore.dev>
In-Reply-To: <453291@nixpkgs.nixlore.dev>
References: <453291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453291#issuecomment-3419649759
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 4. revert, because regressions always require immediate revert, regardless if they have major import or not?

It's not because regressions always require immediate revert, but because

- Breaking local nixpkgs-review on aarch64-linux is definitely of major import 
- This pURL thing has introduced a dependency of meta on src, which is not desirable. The use cases broken are *symptoms* of this issue.
