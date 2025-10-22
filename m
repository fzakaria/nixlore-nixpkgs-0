From: "lunaticabs" <lunaticabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mat4py: init at 0.6.0
Date: Wed, 22 Oct 2025 12:14:20 +0000
Message-ID: <454464.c3432068171@nixpkgs.nixlore.dev>
In-Reply-To: <454464@nixpkgs.nixlore.dev>
References: <454464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454464#issuecomment-3432068171
X-GitHub-Login: lunaticabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I guess that's because fetchFromGithub is slightly different from fetchPypi?
> 
> They should be essentially the same. (the hash might difer) I guess upstream did something tricky when published to pypi.

But `setuptools` only cares about the name in `setup.py` when define the name of the package, isn't it?
