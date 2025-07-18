From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Portable dependencies?
Date: Fri, 18 Jul 2025 11:22:48 +0000
Message-ID: <425977.c3089145027@nixpkgs.nixlore.dev>
In-Reply-To: <425977@nixpkgs.nixlore.dev>
References: <425977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425977#issuecomment-3089145027
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, if you are end-user-packaging Tor and vendoring the libraries, I hope that you remind your users to keep up to date, and to migrate to something if you stop updating the deps! (Attacking Tor via a too-old vendored TLS library is both plausible and attractive; and it can happen due to your users forgetting that this bundle needs separate updates, not via a fault of your own)
