From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localsend: add zlib runtime dependency
Date: Mon, 09 Nov 2026 18:37:22 +0000
Message-ID: <585411.c6748245244@nixpkgs.nixlore.dev>
In-Reply-To: <585411@nixpkgs.nixlore.dev>
References: <585411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585411#issuecomment-6748245244
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix works for me too.

I'm not sure why it broke? Localsend works fine pre-#580394, e.g. at rev 98d5e8a5c13ec5de0d5a4d569f61a5e0480177c9. It looks like the culprit may be https://github.com/NixOS/nixpkgs/pull/574432? Other Flutter apps (e.g. yubioauth-flutter) seem unaffected though...
