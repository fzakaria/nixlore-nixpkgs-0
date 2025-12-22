From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix broken-string-escape
Date: Mon, 22 Dec 2025 09:07:58 +0000
Message-ID: <473065.r3603169826@nixpkgs.nixlore.dev>
In-Reply-To: <473065@nixpkgs.nixlore.dev>
References: <473065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473065#pullrequestreview-3603169826
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> I would prefer if GitHub didn't feel the need to ping everyone involved here since it doesn't really impact the logic of these derivations

Unfortunately, given the nature of the mistakes in Nixpkgs it does actually affect the logic of the code in several cases (we could of course "fix" the warning without changing the contents of the strings displayed, but that warning is there for a reason as it points to bugs so instead we change the string to do the correct thing instead, which is a logic change)
