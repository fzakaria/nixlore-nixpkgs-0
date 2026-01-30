From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jjui: jujutsu 0.36.0 is required for jjui 0.9.10, but stable provides only 0.35.0
Date: Fri, 30 Jan 2026 19:15:35 +0000
Message-ID: <485249.c3825283786@nixpkgs.nixlore.dev>
In-Reply-To: <485249@nixpkgs.nixlore.dev>
References: <485249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485249#issuecomment-3825283786
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> add jujutsu as dependency to this package

Please dont

> add a test upstream so that jjui -version returns an exit code > 0 when jujutsu is not found / is not at the minimum version?

Seems like the package runs tests already: https://github.com/idursun/jjui/tree/main/test . If the tests were actually run in nixpkgs and didn't detect the issue, maybe contact upstream to test this behavior ?
