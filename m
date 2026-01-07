From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ark: init wrapper
Date: Wed, 07 Jan 2026 02:02:47 +0000
Message-ID: <471079.c3717035734@nixpkgs.nixlore.dev>
In-Reply-To: <471079@nixpkgs.nixlore.dev>
References: <471079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471079#issuecomment-3717035734
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `setup-hook` won't set a system-wide JUPYTER_PATH we'd have to use another approach for it to work in a NixOS configuration. A few things I can think of:

1. Pass the IDE and wrap it like we were doing before. Use `jupyter` as the default and override with `zed-editor`. I'm not sure how much tinkering it would take to get this to work properly.
2. Require users to set this themselves in something like `environment.sessionVariables`.

I'll let you know if I come up with other ideas.
