From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.afdko: remove ~65 MB of unnecessary tests, cache and source code
Date: Tue, 07 Apr 2026 11:04:26 +0000
Message-ID: <507473.c4198500415@nixpkgs.nixlore.dev>
In-Reply-To: <507473@nixpkgs.nixlore.dev>
References: <507473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507473#issuecomment-4198500415
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should also remove
```
cmake
CMakeLists.txt
CODE_OF_CONDUCT.md
CONTRIBUTING.md
CPPLINT.cfg
docs
LICENSE.md
MANIFEST.in
NEWS.md
pyproject.toml
README.md
renovate.json
requirements-dev.txt
requirements.txt
setup.cfg
setup.py
```

What's going on with there installPhase?
