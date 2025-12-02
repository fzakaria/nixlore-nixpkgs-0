From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vde2: fix build with gcc15
Date: Tue, 02 Dec 2025 20:23:03 +0000
Message-ID: <467021.c3603824407@nixpkgs.nixlore.dev>
In-Reply-To: <467021@nixpkgs.nixlore.dev>
References: <467021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467021#issuecomment-3603824407
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `staging` would be better here.
As a far as I know there are no periodic merges from `staging-nixos` to other branches.
So for gcc15 purposes after this PR gets merged we would need to wait until it goes through `staging-nixos` manual merge cycle:
`staging-nixos` (manual)-> `master` (periodic)-> `staging`

To get it into `staging`, where gcc15 will be.
