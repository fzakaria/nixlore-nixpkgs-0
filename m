From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-webui: build failures
Date: Thu, 20 Nov 2025 13:19:59 +0000
Message-ID: <461605.c3558029923@nixpkgs.nixlore.dev>
In-Reply-To: <461605@nixpkgs.nixlore.dev>
References: <461605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461605#issuecomment-3558029923
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @sarahec that this should be fixed upstream.

Maintaining a separate set of versions of open-webui's `langchain-*` dependencies would be pretty annoying, especially since the these packages have so many interdependencies.

My guess, without having looked at the open-webui codebase, is that it could even be easier to just write a patch for open-webui.
