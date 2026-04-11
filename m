From: "caverav" <caverav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra-extensions.ghidra-mcp: init at 5.1.0
Date: Sat, 11 Apr 2026 00:53:33 +0000
Message-ID: <503500.c4227516658@nixpkgs.nixlore.dev>
In-Reply-To: <503500@nixpkgs.nixlore.dev>
References: <503500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503500#issuecomment-4227516658
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@BonusPlay It's failing on darwin 64 in nixpkgs-review-gha for some reason, issues with the Gradle daemon. Has this happened with other extensions? I'm not sure if this is normal. Running nixpkgs-review on my own Darwin machine works fine, I even tried with `--sandbox true` and it still works.
