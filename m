From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] apache-airflow: 2.10.5 -> 3.1.6
Date: Tue, 06 Jan 2026 14:26:25 +0000
Message-ID: <434461.c3714907258@nixpkgs.nixlore.dev>
In-Reply-To: <434461@nixpkgs.nixlore.dev>
References: <434461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434461#issuecomment-3714907258
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > AF developers support both branches for a while (I googled EOL in Apr 2026), thus why I didn't wipe the 2.x package, I created a PR updating the 2.x as well (it probably needs similar fixes as this one)
> 
> OK; just that they support multiple versions upstream is not enough of a reason (to me, at least) to create two different packages in Nixpkgs. If there is no reason _for Nixpkgs users_ to require keeping the 2.x version, then we shouldn't do it. If no such argument has been brought up, we should default to updating instead of adding a new package.

cc @gbpdt @ingenieroariel as the maintainers of the current apache airflow 2.x package - WDYT? Should we just update straight to v3 and keep only a single version? Or is there a specific reason to keep both v2 and v3?
