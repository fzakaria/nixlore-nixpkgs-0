From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: add license information
Date: Mon, 13 Jul 2026 14:02:05 +0000
Message-ID: <540767.c4958771728@nixpkgs.nixlore.dev>
In-Reply-To: <540767@nixpkgs.nixlore.dev>
References: <540767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540767#issuecomment-4958771728
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you describe how you’ve added this information? I suppose algorithmically, so in this case, I’d argue it might be easier to review how you did it than the result, which would be impossible to verify manually

EDIT: woops, I see now that this is added to generate-packages.R! Then I wonder; perhaps this PR should focus on adding only this, and the licenses get added next time we bump the tree (which we’re doing currently)
