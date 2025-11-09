From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pycookiecheat: add optional dependencies
Date: Sun, 09 Nov 2025 12:52:06 +0000
Message-ID: <459709.c3508264144@nixpkgs.nixlore.dev>
In-Reply-To: <459709@nixpkgs.nixlore.dev>
References: <459709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459709#issuecomment-3508264144
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's a fair point. Should be relatively easy to do the same for kwallet for KDE users.

Started a tracking issue, I should be able to make these changes soon: <https://github.com/n8henrie/pycookiecheat/issues/81>

In my notes, I had [mentioned also needing [libsecret-1-dev](https://github.com/n8henrie/pycookiecheat/blob/fe0d6896eda7a5687460843102625fe2e3b6d485/README.md?plain=1#L29) -- but it sounds like for you it works without? Are you on nixos?

I should also try to make these work for other distros. Looks like pygobject needs `--system-site-packages` to work from a venv on other distros? Will have to look into this a little more.
