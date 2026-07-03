From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocq-core: update repo, build coq-core and coqide-server
Date: Fri, 03 Jul 2026 05:52:08 +0000
Message-ID: <537939.c4872986681@nixpkgs.nixlore.dev>
In-Reply-To: <537939@nixpkgs.nixlore.dev>
References: <537939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537939#issuecomment-4872986681
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl that makes sense for rocqide the GUI app, but this PR just adds the cli part. The coqidetop binary is part of coqide-server here, and is a part of nixpkgs's `coq` derivation.
