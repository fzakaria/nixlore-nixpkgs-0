From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/profiles: remove hardened
Date: Sat, 21 Mar 2026 10:52:35 +0000
Message-ID: <501199.c4103069441@nixpkgs.nixlore.dev>
In-Reply-To: <501199@nixpkgs.nixlore.dev>
References: <501199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501199#issuecomment-4103069441
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We converged on not enforcing it because it would keep the minimum required diff smaller. Otherwise you may have situations where a rename would also be a moving, and that would make reviews more of a hassle. (Maybe worth noting in the design doc! @getpsyched could you add a sentence there?)

But yes, please don't just ditch old URLs.
