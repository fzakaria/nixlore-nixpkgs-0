From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: remove frontend firewalling option
Date: Thu, 13 Aug 2026 22:50:05 +0000
Message-ID: <550733.c5287274101@nixpkgs.nixlore.dev>
In-Reply-To: <550733@nixpkgs.nixlore.dev>
References: <550733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550733#issuecomment-5287274101
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what do you think of making a small custom "nixos" HA integration that configures the TCP port declaratively?

Rather than something specific to that, I'd suggest a custom component that sets arbitrary values in the database, the port being one of them.
