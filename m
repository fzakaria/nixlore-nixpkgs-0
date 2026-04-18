From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: enable split sections on darwin
Date: Sat, 18 Apr 2026 16:10:04 +0000
Message-ID: <503187.c4274074123@nixpkgs.nixlore.dev>
In-Reply-To: <503187@nixpkgs.nixlore.dev>
References: <503187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503187#issuecomment-4274074123
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh I accidentally delete the branch.

> There's no difference in code size because the option is not really supported on Darwin right now

Given the option seems to have no effect either way, if we want to special-case for darwin I'd warn when the options is explicitly set to true rather than default to false
