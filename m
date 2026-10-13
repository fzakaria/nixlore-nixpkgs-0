From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] telegram-desktop.unwrapped: 7.2.9 -> 7.3.1
Date: Tue, 13 Oct 2026 00:20:31 +0000
Message-ID: <573040.c6135178483@nixpkgs.nixlore.dev>
In-Reply-To: <573040@nixpkgs.nixlore.dev>
References: <573040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573040#issuecomment-6135178483
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW cmark-gfm isn't used from system since 7.1.x due to it being forked (and the earlier versions have a bundled copy just as well). 7.3.0 is also the first version supporting X11 embedding with webkitgtk 6.0 so it's preferred in all cases now.
