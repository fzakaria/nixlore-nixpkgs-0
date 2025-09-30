From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cffi: 1.17.1 -> 2.0.0
Date: Tue, 30 Sep 2025 22:22:51 +0000
Message-ID: <445749.c3353983931@nixpkgs.nixlore.dev>
In-Reply-To: <445749@nixpkgs.nixlore.dev>
References: <445749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445749#issuecomment-3353983931
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was there a reason to use the already built cffi from within isPyPy instead of just building it from source?

Per cffi's setup.py: "On PyPy, cffi is preinstalled and it is not possible, at least for now, to install a different version."
