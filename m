From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI: Automatically notify/request review of maintainers for dependents affected by the addition of knownVulnerabilities
Date: Fri, 29 Aug 2025 21:32:19 +0000
Message-ID: <438368.c3238333157@nixpkgs.nixlore.dev>
In-Reply-To: <438368@nixpkgs.nixlore.dev>
References: <438368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438368#issuecomment-3238333157
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder whether we should just ping maintainers of _removed_ packages in general - no matter whether the files for these packages were changed or not.

+1 from me here. I regularly drop old crusty packages and am careful to notify the old maintainers, but the fact we can do drop PRs that never notify a maintainer until the changes end up hitting channels and people complain is not great. Whether that is because `knownVulnerabilities` or a "normal" package drop
