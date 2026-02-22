From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jupyter{,-all}: set pname and version
Date: Sun, 22 Feb 2026 22:53:59 +0000
Message-ID: <493027.r3838660947@nixpkgs.nixlore.dev>
In-Reply-To: <493027@nixpkgs.nixlore.dev>
References: <493027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493027#pullrequestreview-3838660947
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the main program here should be `jupyter` instead of `jupyter-notebook`?
You are supposed to run `jupyter lab` or `jupyter notebook`, see https://jupyter.org/install
