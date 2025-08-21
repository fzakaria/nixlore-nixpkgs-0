From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pybind11: catch -> catch2
Date: Thu, 21 Aug 2025 07:43:07 +0000
Message-ID: <431558.c3209386024@nixpkgs.nixlore.dev>
In-Reply-To: <431558@nixpkgs.nixlore.dev>
References: <431558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431558#issuecomment-3209386024
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With this, we correctly get:
> 
> ```
> -- Building interpreter tests using Catch v2.13.10
> ```

Is it just building the tests, or is it actually running them? It probably should be running them, i can only see the pytest checks in the logs. But i have not looked upstream where it'd be invoking interpreter tests and whether that would even generate log output.
