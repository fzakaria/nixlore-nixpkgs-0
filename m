From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `codexia`, `codexia-web`: init at 0.26.0
Date: Sat, 04 Apr 2026 18:19:06 +0000
Message-ID: <502999.c4187530640@nixpkgs.nixlore.dev>
In-Reply-To: <502999@nixpkgs.nixlore.dev>
References: <502999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502999#issuecomment-4187530640
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@delafthi what do you mean by duplication? The Nix code is shared between the two, and from the user perspective most will use either web-only or desktop, not both.

As I said, I reject the idea of package flags because the UX is poor and in code duplication vs UX one should certainly choose UX. Especially considering the above note.
