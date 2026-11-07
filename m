From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dawarich: use systemd socket activation for the web service
Date: Sat, 07 Nov 2026 17:31:24 +0000
Message-ID: <583807.r5814022103@nixpkgs.nixlore.dev>
In-Reply-To: <583807@nixpkgs.nixlore.dev>
References: <583807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583807#pullrequestreview-5814022103
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This overall looks good to me, I quite like it when we use unix sockets instead of TCP. @hesiod any thoughts, or should I merge?

Regarding the socket restarting problem, I think it definitely should be handled at a nixpkgs-level, but reading a bit through the previous issues, it seems like it's not an easy feat. I'm fine keeping the workaround here, but I don't think it makes sense to do it this way for the other 70-ish packages you mentioned.

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
