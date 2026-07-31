From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opn2bankeditor: 1.3-unstable-2026-05-05 -> 1.3-unstable-2026-07-24
Date: Fri, 31 Jul 2026 21:31:44 +0000
Message-ID: <545716.c5147645978@nixpkgs.nixlore.dev>
In-Reply-To: <545716@nixpkgs.nixlore.dev>
References: <545716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545716#issuecomment-5147645978
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No real point if CI evaluation indicates that a PR only causes the touched package to be rebuilt, like here. If there's multiple, due to the package having reverse dependencies, then `nixpkgs-review` will build those too (but not any of the `.passthru.tests`).
