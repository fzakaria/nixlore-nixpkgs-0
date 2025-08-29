From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yq-go: add manpage
Date: Fri, 29 Aug 2025 19:53:36 +0000
Message-ID: <438269.c3238092403@nixpkgs.nixlore.dev>
In-Reply-To: <438269@nixpkgs.nixlore.dev>
References: <438269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438269#issuecomment-3238092403
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the topic of trying to avoid `pandoc` rebuilds, there is an open PR for nuspell (https://github.com/NixOS/nixpkgs/pull/437567) that seeks to avoid this exact problem by exposing the manpages as a separate derivation. Might be an idea worth considering for this derivation as well.
