From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.withPackages: python wrapper doesn't load generated env on x86_64-linux (emulated on darwin with rosetta)
Date: Sun, 16 Nov 2025 01:31:52 +0000
Message-ID: <461884.c3537306007@nixpkgs.nixlore.dev>
In-Reply-To: <461884@nixpkgs.nixlore.dev>
References: <461884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461884#issuecomment-3537306007
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Dug into this myself for Fish before seeing this issue, and it’s weirder than you may think: executing the binary by absolute path works fine, but `PATH=/path/to/python3-env/bin python3` does not.

@dwt I agree "--resolve-argv0" won't fix the problem for you, it's for fixing the above problem. Thanks for your time and work.
