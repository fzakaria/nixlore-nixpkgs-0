From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] macvim: 181 -> 182
Date: Wed, 29 Oct 2025 08:48:21 +0000
Message-ID: <455760.c3460412813@nixpkgs.nixlore.dev>
In-Reply-To: <455760@nixpkgs.nixlore.dev>
References: <455760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455760#issuecomment-3460412813
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just pushed changes to remove some more of the stuff we don't need, to make it use the system-configured Xcode.app with an override point of `withXcodePath` (mostly so users can opt in to using the `darwin.xcode_*` packages if they want to), and to use `apple-sdk_14` since that appears to be the latest version that MacVim has version checks for.
