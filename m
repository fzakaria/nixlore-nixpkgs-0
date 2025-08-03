From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove empty with lib.maintainers and lib.maintainers
Date: Sun, 03 Aug 2025 14:45:00 +0000
Message-ID: <428974.c3148471610@nixpkgs.nixlore.dev>
In-Reply-To: <428974@nixpkgs.nixlore.dev>
References: <428974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428974#issuecomment-3148471610
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last time when we tried to add nixd as a diagnose tool on review, @pbsds had issue with `maintainers = [];` because it seemed to be less welcoming. Although that opinion is debatable, I'd say this change is even worse, because people won't find the fact that there's no maintainers, and will be given an impression that a maintainer isn't needed for the package.
