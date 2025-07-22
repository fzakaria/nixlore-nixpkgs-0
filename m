From: "M0ustach3" <M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nomachine-client: 8.13.1 -> 9.1.24
Date: Tue, 22 Jul 2025 16:55:22 +0000
Message-ID: <425882.c3103873934@nixpkgs.nixlore.dev>
In-Reply-To: <425882@nixpkgs.nixlore.dev>
References: <425882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425882#issuecomment-3103873934
X-GitHub-Login: M0ustach3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
The commit itself looks good but you should apply the commit conventions of nixpkgs ( https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions ). For example, here, you want to update a package version, therefore your commit *and* PR should be something like `machine-client: 8.13.1 -> 9.0.188`

I advise you rebase your commits to follow this convention, and change the title of your PR :)
