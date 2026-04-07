From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsdist: 2.0.2 -> 2.0.3
Date: Tue, 07 Apr 2026 13:37:36 +0000
Message-ID: <507601.c4199370034@nixpkgs.nixlore.dev>
In-Reply-To: <507601@nixpkgs.nixlore.dev>
References: <507601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507601#issuecomment-4199370034
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For version 25.11, can I do a backport, or do I do a manual backport with version 1.9.12?

Probably manual, since the label backport only cherry-picks the commits in the labeled PR, and the version on stable is 1.9.10. So the label backport will probably fail.
