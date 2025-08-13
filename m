From: "evenbrenden" <evenbrenden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alsa-utils: Cannot find ALSA plugins on non-NixOS system
Date: Wed, 13 Aug 2025 12:36:09 +0000
Message-ID: <432786.c3183739019@nixpkgs.nixlore.dev>
In-Reply-To: <432786@nixpkgs.nixlore.dev>
References: <432786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432786#issuecomment-3183739019
X-GitHub-Login: evenbrenden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can make a PR, but I''m still not sure which approach to take. I quickly tested all the binaries in `alsa-utils` and came up with the list in the description, but for all I know, plugins could be loaded later in some other call paths that I didn't test. So I'm wondering if we should wrap _all_ the binaries. That would also handle any later changes upstream.
