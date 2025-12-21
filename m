From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: fix cross compilation
Date: Sun, 21 Dec 2025 16:50:07 +0000
Message-ID: <472619.c3679087032@nixpkgs.nixlore.dev>
In-Reply-To: <472619@nixpkgs.nixlore.dev>
References: <472619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472619#issuecomment-3679087032
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pinned node is still used at least in `libsignal-node`. I think node LTS is likely to work so I'm not opposed to unpinning it but this can be done in a separate PR.
