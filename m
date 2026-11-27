From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] awscli: deprecate and mark for removal in 27.05
Date: Fri, 27 Nov 2026 05:04:21 +0000
Message-ID: <583585.c7210324881@nixpkgs.nixlore.dev>
In-Reply-To: <583585@nixpkgs.nixlore.dev>
References: <583585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583585#issuecomment-7210324881
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git-remote-codecommit` works fine without AWS CLI v1.

At runtime it only needs `botocore`, and `awscli.plugin` is only imported optionally (to load plugins), which was never the case in this package anyway since `awscli` was only a check input.
