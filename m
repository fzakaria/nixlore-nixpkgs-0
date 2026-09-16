From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.dask: 2026.7.1 -> 2026.8.0
Date: Wed, 16 Sep 2026 21:04:56 +0000
Message-ID: <558699.c5704490583@nixpkgs.nixlore.dev>
In-Reply-To: <558699@nixpkgs.nixlore.dev>
References: <558699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558699#issuecomment-5704490583
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> >500 is a soft threshold yes, but 894 rebuilds on linux is a lot less so. On the list of rebuilds i can also spot quite a few expensive builds as well which would block use of nixpkgs-review for many contributors through the evening and night until hydra catches up sometime tomorrow.
> 
> Going by https://github.com/NixOS/nixpkgs/actions/workflows/periodic-merge-6h.yml it seems staging is behind master only recently.
> 
> I'm not explicitly blocking merging this to master, but i do not like it and do not find it warranted.

Oh you're right to push there. I thought the rebuild count was actually much closer to 500. Yup, let's go for `staging` actually.
