From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] processing: Move to gradle-based build
Date: Mon, 01 Dec 2025 13:33:08 +0000
Message-ID: <466611.c3596573157@nixpkgs.nixlore.dev>
In-Reply-To: <466611@nixpkgs.nixlore.dev>
References: <466611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466611#issuecomment-3596573157
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> set meta.mainProgram to Processing

Thanks, done!

> Unfortunate, this is a script-breaking and confusing change. Could we ship a processing symlink?

Presumably this would put both `processing` and `Processing` into my environment if I were to use `nix profile install nixpkgs#processing`, so not sure this is desirable either. I don't have a strong opinion on this either way, but for now I just went with the meta attribute.
