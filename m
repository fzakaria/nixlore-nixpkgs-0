From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plausible: 2.1.5 -> 3.0.1
Date: Mon, 11 Aug 2025 14:18:45 +0000
Message-ID: <425757.c3175059513@nixpkgs.nixlore.dev>
In-Reply-To: <425757@nixpkgs.nixlore.dev>
References: <425757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425757#issuecomment-3175059513
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just curious if anything needs to change in the module?
> 
> Release note indicated CLICKHOUSE_SKIP_USER_SETUP needs to be set

That seems to be specific for the clickhouse container in their docker compose setup. I don't think this is relevant to us in this case.
