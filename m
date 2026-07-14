From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] telegram-desktop: 6.9.3 -> 7.0.2
Date: Tue, 14 Jul 2026 20:41:05 +0000
Message-ID: <541925.c4973796835@nixpkgs.nixlore.dev>
In-Reply-To: <541925@nixpkgs.nixlore.dev>
References: <541925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541925#issuecomment-4973796835
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW, you can add cmark-gfm to buildInputs to avoid tdesktop building it. And just like I said in the prevoius PR, you can remove clang since there's no bundled libdispatch anymore (and older forks will gracefully fallback to QThreadPool impl).

Thanks, fixed.
