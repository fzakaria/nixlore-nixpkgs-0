From: "andreashgk" <andreashgk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepseek-harness: init at 0.2.0-rc.2
Date: Fri, 09 Oct 2026 21:20:42 +0000
Message-ID: <571214.c6089455454@nixpkgs.nixlore.dev>
In-Reply-To: <571214@nixpkgs.nixlore.dev>
References: <571214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571214#issuecomment-6089455454
X-GitHub-Login: andreashgk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works for me, with the exception of adding plugins. When adding a plugin through the UI or `dsh plugin --profile web add <plugin>` , it complains about pnpm being missing. I think this would be fixed by adding it as a runtime input?
(currently, adding pnpm in a nix shell of course works as a workaround for now)
