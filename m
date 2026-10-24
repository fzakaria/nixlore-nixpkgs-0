From: "libewa" <libewa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linux-manual-7.3
Date: Sat, 24 Oct 2026 05:50:34 +0000
Message-ID: <577968.c6380569900@nixpkgs.nixlore.dev>
In-Reply-To: <577968@nixpkgs.nixlore.dev>
References: <577968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577968#issuecomment-6380569900
X-GitHub-Login: libewa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One would think that backporting would also ensure that no dependent packages fail…
But linux-manual doesn't depend on linux in the normal way, it simply always uses the same src.
