From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauon: prefer upstream executable name
Date: Thu, 10 Sep 2026 13:18:32 +0000
Message-ID: <561757.r5167573243@nixpkgs.nixlore.dev>
In-Reply-To: <561757@nixpkgs.nixlore.dev>
References: <561757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561757#pullrequestreview-5167573243
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nevermind, the symlink means this won't ever break anyone doing `"${tauon}/bin/tauon"`, so I'll just swap the symlink and the `mainProgram` next update so `getExe` and `"${tauon}/bin/tauonmb"` work as intended too.

Reviewed-by: alfarelcynthesis <alfarelcynthesis@users.noreply.github.com>
