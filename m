From: "fooker" <fooker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perses: 0.53.1 -> 0.54.0
Date: Tue, 18 Aug 2026 14:30:40 +0000
Message-ID: <552704.c5329639072@nixpkgs.nixlore.dev>
In-Reply-To: <552704@nixpkgs.nixlore.dev>
References: <552704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552704#issuecomment-5329639072
X-GitHub-Login: fooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>       * Follow-up worth discussing: the module extracts those ~260 MiB into `/run/perses/plugins` (tmpfs, i.e. RAM) on every boot on real systems too. Pointing the plugin path at the state directory instead might be the better long-term default — happy to prepare that as a separate PR.

I'd be happy to see a PR for this. Not sure about the implications for updates, but it'll be worth a try.
