From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine: move gettext to nativeBuildInputs
Date: Fri, 25 Jul 2025 08:41:29 +0000
Message-ID: <428239.c3116924168@nixpkgs.nixlore.dev>
In-Reply-To: <428239@nixpkgs.nixlore.dev>
References: <428239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428239#issuecomment-3116924168
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The gettext tools are only needed at build time.  

> There's no runtime dependency on any part of
gettext at all.  

Source: https://list.winehq.org/pipermail/wine-devel/2012-October/097651.html

So, it is reasonable to remove `gettext` from `buildInputs`.
