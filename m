From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OIDC secret not part of secret credential env vars in Dawarich module
Date: Sat, 25 Jul 2026 09:25:41 +0000
Message-ID: <545545.c5077979204@nixpkgs.nixlore.dev>
In-Reply-To: <545545@nixpkgs.nixlore.dev>
References: <545545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545545#issuecomment-5077979204
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently using `extraEnvFiles` in my setup: https://github.com/diogotcorreia/dotfiles/blob/29f755d164323d6137c17068bf4b6f5eee79e604/hosts/hera/dawarich.nix#L49

But you're right, we should have a proper way to do this 🤔

The simply way is to just add `oidc` options like for the other ones, but we would have the same problem for future options. Perhaps we should create `secretEnvironment` instead? Or have, a bit like Immich, a `._file` if it's a secret?
