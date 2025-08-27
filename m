From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] linux_hardened: only provide latest LTS and latest stable version
Date: Wed, 27 Aug 2025 09:15:56 +0000
Message-ID: <432561.c3227428388@nixpkgs.nixlore.dev>
In-Reply-To: <432561@nixpkgs.nixlore.dev>
References: <432561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432561#issuecomment-3227428388
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, this was me screwing up a rebase. The `lts`-flag is added here (in fact, `mainline.nix` is only called for stuff from `kernels-org.json`), I just removed the flag by accident for testing :facepalm: 

Sorry, fix will come in a minute.
