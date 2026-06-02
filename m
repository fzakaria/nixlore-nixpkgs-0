From: "erics118" <erics118@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hadolint: fix Paths_ references on aarch64-darwin
Date: Tue, 02 Jun 2026 19:32:42 +0000
Message-ID: <526202.c4606335850@nixpkgs.nixlore.dev>
In-Reply-To: <526202@nixpkgs.nixlore.dev>
References: <526202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526202#issuecomment-4606335850
X-GitHub-Login: erics118
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hadolint does use the ShellCheck library, but the library has been compiled into hadolint. So, we can remove the (now unnecessary) store path reference to the ShellCheck package, as we don't need the ShellCheck package at runtime

The referenced issue https://github.com/NixOS/nixpkgs/issues/318013 explains it pretty well too
