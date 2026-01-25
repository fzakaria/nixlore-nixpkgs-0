From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_walker_0.13.26_=E2=86=92_2.0.0?=
Date: Sun, 25 Jan 2026 19:41:57 +0000
Message-ID: <448779.c3797141455@nixpkgs.nixlore.dev>
In-Reply-To: <448779@nixpkgs.nixlore.dev>
References: <448779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448779#issuecomment-3797141455
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would favor building the providers as a single package (maybe with overrideable toggling) or as individual packages. The module could then drive the package for exposing control, if desired.
