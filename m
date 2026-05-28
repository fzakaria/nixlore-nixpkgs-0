From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix tmpfiles errors when mount is noatime
Date: Thu, 28 May 2026 08:26:00 +0000
Message-ID: <523026.c4562095470@nixpkgs.nixlore.dev>
In-Reply-To: <523026@nixpkgs.nixlore.dev>
References: <523026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523026#issuecomment-4562095470
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But systemd/systemd@df45055 does not seem to be included in the 260.2 tag, right?

according to github's webui, it's only in v261 release candidates

https://github.com/user-attachments/assets/e4da137d-37a1-4673-9658-46cda7ea3fe0

however, this commit with slightly different changes _is_ in v260.2

https://github.com/systemd/systemd/commit/77b550c4dfbadf3408417f94303b4558df63f818
