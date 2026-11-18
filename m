From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] openssh: default withLdns to false
Date: Wed, 18 Nov 2026 20:22:30 +0000
Message-ID: <578329.c6990534288@nixpkgs.nixlore.dev>
In-Reply-To: <578329@nixpkgs.nixlore.dev>
References: <578329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578329#issuecomment-6990534288
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a reason I needed to ask "do we really need this" 😉 

In the end, (hopefully) no harm, but I think we may want to have a policy of "if it's not security relevant or a _really_ bad bug it doesn't get backported if it's a package that's also a channel blocker."
