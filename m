From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script: update dependencies; workflows/{bot,check,teams}: pin bottleneck version
Date: Mon, 16 Feb 2026 22:25:57 +0000
Message-ID: <490715.c3910758469@nixpkgs.nixlore.dev>
In-Reply-To: <490715@nixpkgs.nixlore.dev>
References: <490715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490715#issuecomment-3910758469
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just because of the `npm audit fix`. I'm not aware of any exploit of the fixed dependencies, and the way it would have been exploited is by hanging the CI. So no action needed.
