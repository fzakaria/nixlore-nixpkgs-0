From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: patch for issue #434096
Date: Sat, 27 Sep 2025 01:00:30 +0000
Message-ID: <442479.c3340912852@nixpkgs.nixlore.dev>
In-Reply-To: <442479@nixpkgs.nixlore.dev>
References: <442479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442479#issuecomment-3340912852
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’m not aware of such a case in nixpkgs right now

My concern is specifically python packages which wrap the cmake run in `setup.py` or similar, e.g. the three matches to `ag 'environ.get..cmakeFlags.' pkgs/development/python-modules`. It seems, however, they might still work because of the `CUDAToolkit_ROOT` environment variable.

Finally, we still do not have any satisfactory explanation to how and where `NIX_DEBUG=4` leads to an expansion
