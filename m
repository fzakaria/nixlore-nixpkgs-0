From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustdesk
Date: Sat, 06 Jun 2026 10:11:14 +0000
Message-ID: <527155.c4638215306@nixpkgs.nixlore.dev>
In-Reply-To: <527155@nixpkgs.nixlore.dev>
References: <527155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527155#issuecomment-4638215306
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice find! I think we are running into #524215?

#524430 does not seem to fix it since the backport was already in `nixos-26.05` at `6b316287bae2ee04c9b93c8c858d930fd07d7338`. Probably we need #525255 since it's a submodule. It's currently on `nixos-unstable-small` and has not been backported, hopefully it works, and we can close this once it is backported to stable.
