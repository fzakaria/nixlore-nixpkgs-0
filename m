From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] cudaPackages_{11,12_0,12_1,12_2,12_3,12_4,12_5}: drop
Date: Thu, 21 Aug 2025 21:25:17 +0000
Message-ID: <434827.c3212118046@nixpkgs.nixlore.dev>
In-Reply-To: <434827@nixpkgs.nixlore.dev>
References: <434827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434827#issuecomment-3212118046
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Whoops; I only verified the eval without `cudaSupport`. _Now_ it should be fixed… (but I’m wondering if keeping the attribute “around” like this is really worth it after all).
> 
> It does occur to me that `nixpkgs-review` should probably force a local evaluation if the `config` used differs from what our CI uses... @GaetanLepage any idea how difficult that would be to implement? I know it'd be helpful for CUDA reviews!

True, the evaluation identification should be more precise than just the PR number.
It should not be too hard to disable remote evaluation fetching as soon as the requested config is not empty.
