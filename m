From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: add root directory ownership check
Date: Tue, 12 Aug 2025 17:52:19 +0000
Message-ID: <432399.c3180397075@nixpkgs.nixlore.dev>
In-Reply-To: <432399@nixpkgs.nixlore.dev>
References: <432399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432399#issuecomment-3180397075
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not convinced that this change is desirable. It's not only about sandboxes in which we cannot build anymore. I think it's a sensible use-case to run nixos-install on a normal directory not owned by root.

I'm in favour of reverting.
