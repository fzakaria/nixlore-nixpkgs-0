From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: redirect switch-to-configuration stdout to stderr
Date: Fri, 27 Mar 2026 01:48:22 +0000
Message-ID: <503712.c4139494909@nixpkgs.nixlore.dev>
In-Reply-To: <503712@nixpkgs.nixlore.dev>
References: <503712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503712#issuecomment-4139494909
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Why not change this in stc directly?
> 
> We could, and I think we should, but it's nixos-rebuild that's guaranteeing that it will only ever output the final store path on stdout, so I think it makes sense that it also makes sure that it does so by never passing stdout to any subprocesses.

Fair enough!
