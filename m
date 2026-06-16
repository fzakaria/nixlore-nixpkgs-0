From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oscar64: remove useless attribute
Date: Tue, 16 Jun 2026 21:04:47 +0000
Message-ID: <532464.c4723637842@nixpkgs.nixlore.dev>
In-Reply-To: <532464@nixpkgs.nixlore.dev>
References: <532464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532464#issuecomment-4723637842
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah :thinking: I expected this to result in `make $makeFlags compiler`, ~~could we add `"compiler"` to `makeFlags` instead?~~

I guess this should be `buildFlags = [ "compiler" ];` instead, my bad.
