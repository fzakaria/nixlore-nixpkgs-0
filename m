From: "nicdumz" <nicdumz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyseerr: rename jellyseerr to seerr
Date: Tue, 17 Feb 2026 11:19:36 +0000
Message-ID: <450093.c3914112627@nixpkgs.nixlore.dev>
In-Reply-To: <450093@nixpkgs.nixlore.dev>
References: <450093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450093#issuecomment-3914112627
X-GitHub-Login: nicdumz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would there be a way for `services.jellyseerr` settings to be automatically ported to `services.seerr`, with a deprecation notice?

I would perhaps believe that the smoothest migration for users would be that for one major nixpkgs release `services.jellyseerr` still works (alongside `services.seerr`), but warns. And that after one major release, `services.jellyseerr` stops working.
