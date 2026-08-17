From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: add otlp and storage config sections
Date: Mon, 17 Aug 2026 18:58:08 +0000
Message-ID: <552821.c5318923220@nixpkgs.nixlore.dev>
In-Reply-To: <552821@nixpkgs.nixlore.dev>
References: <552821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552821#issuecomment-5318923220
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I feel that this would be solved by #471743 ?

Probably. However, that request has been open for 8 months so so I'm not super convinced it'll go that soon (even though you approved an older revision). Even if it does, it's not obvious to me that this is backportable (which I would like to do, except for the deprecation warning). I also don't believe there's a conflict between the PRs. Undoing this commit (deleting its additions) should be quite straightforward. IIUC one can simply overwrite the entire would-be updated blob with the one the PR is pushing.
