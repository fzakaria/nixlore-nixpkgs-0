From: "arcadio" <arcadio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kb-python: init at 0.30.1
Date: Wed, 08 Apr 2026 04:03:52 +0000
Message-ID: <438016.c4203739404@nixpkgs.nixlore.dev>
In-Reply-To: <438016@nixpkgs.nixlore.dev>
References: <438016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438016#issuecomment-4203739404
X-GitHub-Login: arcadio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Compilation error because of template body warning was upgraded to error. I guess in earlier compiler versions it was a warning, so it used to be fine.

In what scenario? I cannot reproduce this with `nix build nixpkgs#kallisto --rebuild`.

I haven't received any build failure notifications from upstream either.
