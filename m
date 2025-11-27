From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig{-shell-completions}: source from codeberg
Date: Thu, 27 Nov 2025 11:37:08 +0000
Message-ID: <465546.c3585391908@nixpkgs.nixlore.dev>
In-Reply-To: <465546@nixpkgs.nixlore.dev>
References: <465546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465546#issuecomment-3585391908
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that `pkgs/applications/editors/vim/plugins/vim-plugin-names` also needs some non-trivial change. It looks like we haven't supported generating plugin derivation from codeberg, so we may have to move it to `non-generated`. I'm not sure about that so I'd prefer you do it in another PR.
