From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: add ability to use alternative gui toolkits
Date: Sat, 17 Oct 2026 21:27:38 +0000
Message-ID: <526194.c6241359879@nixpkgs.nixlore.dev>
In-Reply-To: <526194@nixpkgs.nixlore.dev>
References: <526194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526194#issuecomment-6241359879
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems they've dropped support for appkit too and moved to using Qt everywhere: https://github.com/LadybirdBrowser/ladybird/pull/12267. I suppose I could cut this down to just remove the FIXME, as that's the only useful change. It doesn't look like theres any appkit specific dependencies that can be removed, but lmk if I'm wrong.
