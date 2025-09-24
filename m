From: "bpeetz" <bpeetz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: manim-slides: presentation not working
Date: Wed, 24 Sep 2025 20:45:36 +0000
Message-ID: <440756.c3330655332@nixpkgs.nixlore.dev>
In-Reply-To: <440756@nixpkgs.nixlore.dev>
References: <440756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440756#issuecomment-3330655332
X-GitHub-Login: bpeetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding tests, the python package already tests if it can be imported https://github.com/NixOS/nixpkgs/blob/05d3561fce9755e7be486a32562832d8a3965c44/pkgs/development/python-modules/manim-slides/default.nix#L108-L110 but obviously a full usage test (that would have caught this issue in the first place) would be very nice.

I'm however not able to contribute a test like this in the foreseeable future, due to time constraints.
