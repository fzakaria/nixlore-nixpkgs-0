From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive.withPackages: use new buildEnv (finalAttrs: ...), init texliveFullWithDocs
Date: Mon, 04 May 2026 18:18:29 +0000
Message-ID: <506700.c4373393826@nixpkgs.nixlore.dev>
In-Reply-To: <506700@nixpkgs.nixlore.dev>
References: <506700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506700#issuecomment-4373393826
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to run nixpkgs-review, but it shows evaluation failures complaining failed `androidndkPkgs_27.clang` evaluation when attempting a string interpolation `"androidndkPkgs_${crossSystem.androidNdkVersion}"` while `crossSystem.androidNdkVersion` was `null`.

https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/25305127629/job/74179364561

I anticipate that the issue was result from the `master` branch commits when the CI generates the evaluation result comparison for this PR, so I'll re-run the evaluation jobs to see if it resolves the issue.
