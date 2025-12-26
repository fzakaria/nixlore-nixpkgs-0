From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slurm: add rest options
Date: Fri, 26 Dec 2025 00:56:53 +0000
Message-ID: <473479.c3691871254@nixpkgs.nixlore.dev>
In-Reply-To: <473479@nixpkgs.nixlore.dev>
References: <473479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473479#issuecomment-3691871254
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will giving it a default of {} still have the env variables included with their defaults?

Yes, I checked. A default value of `{}` will result in the defaults of the declared options being used. Even when you manually set the environment setting like this, all other values will use their defaults:
```
evironment = {SLURMRESTD_LISTEN=":8000";};
```
(i.e. SLURMRESTD_JWT="daemon" will still be set).
