From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apparmor: non-absolute PAM modulePath "pam_nologin.so" is unsupported
Date: Wed, 20 May 2026 13:56:51 +0000
Message-ID: <513970.c4499128080@nixpkgs.nixlore.dev>
In-Reply-To: <513970@nixpkgs.nixlore.dev>
References: <513970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513970#issuecomment-4499128080
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the best way to resolve this? Just fix the modules for ly and plasma-login-manager?

Yes!

> Do we also put an assertion in the module path option to force absolute paths?

Interesting idea! Maybe? Beware the substack/include rules.

Maybe we alternatively give up on requiring configs to set absolute paths, and instead auto-resolve non-absolute paths internally? But I'd want to make sure those paths are valid modules in the PAM package.
