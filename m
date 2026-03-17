From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyseerr: rename jellyseerr to seerr
Date: Tue, 17 Mar 2026 17:14:16 +0000
Message-ID: <450093.c4076629687@nixpkgs.nixlore.dev>
In-Reply-To: <450093@nixpkgs.nixlore.dev>
References: <450093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450093#issuecomment-4076629687
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that is a good idea. We should rename/alias the options not duplicate them which is how these things are usually managed. Having both `services.jellyseerr.enable` and `services.seerr.enable` with different values seems that it would cause much more confusion than it would save.

We have an existing mechanism for this, let's use it rather than inventing a new bespoke one. https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion
