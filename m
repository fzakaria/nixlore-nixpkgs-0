From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: XDG Base Directory Specification environment variables
Date: Thu, 23 Oct 2025 19:16:02 +0000
Message-ID: <432111.c3438719389@nixpkgs.nixlore.dev>
In-Reply-To: <432111@nixpkgs.nixlore.dev>
References: <432111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432111#issuecomment-3438719389
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Changed default from true to lib.versionAtLeast config.system.stateVersion "25.11"
> 
> This may be a good start, but I think it would also be wise to add this change to the release notes as well, just so people will know that this behavior was added.

Done. Also rebased on top of `master`.
