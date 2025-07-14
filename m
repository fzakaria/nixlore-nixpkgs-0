From: "donottellmetonottellyou" <donottellmetonottellyou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sdl2-compat: pkg-config failures when including core and extra libraries
Date: Mon, 14 Jul 2025 22:06:05 +0000
Message-ID: <425109.c3071175817@nixpkgs.nixlore.dev>
In-Reply-To: <425109@nixpkgs.nixlore.dev>
References: <425109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425109#issuecomment-3071175817
X-GitHub-Login: donottellmetonottellyou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks very much for the context, I guess that resolves this issue. The way to "fix" this inside nix as I understand it would be to somehow add an option to all of the packages to enable static compilation, or include all of the packages required for it in each package (which I gather is undesired, and not a popular need). At least this will serve as a reference for someone else in the future.
