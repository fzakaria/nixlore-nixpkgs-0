From: "nicdumz" <nicdumz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyseerr: rename jellyseerr to seerr
Date: Wed, 18 Mar 2026 09:26:12 +0000
Message-ID: <450093.c4081003914@nixpkgs.nixlore.dev>
In-Reply-To: <450093@nixpkgs.nixlore.dev>
References: <450093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450093#issuecomment-4081003914
X-GitHub-Login: nicdumz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My main issue with the stateVersion approach remains that new users of the service will still end up with the state directory at /var/lib/jellyseerr, which is very confusing.

No, users installing nix stable after 26.05 will get the new version
