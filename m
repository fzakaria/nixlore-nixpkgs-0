From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: non-nixos systems without locale-archive installed give perl warnings
Date: Thu, 16 Oct 2025 19:54:35 +0000
Message-ID: <443346.c3412623598@nixpkgs.nixlore.dev>
In-Reply-To: <443346@nixpkgs.nixlore.dev>
References: <443346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443346#issuecomment-3412623598
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Speaking of this, LOCPATH is only respected for non-setuid binaries. Is this behavior being respected for our patched-in LOCALE_ARCHIVE env variable too?

I reported this and it was fixed in https://github.com/NixOS/nixpkgs/pull/407951.
