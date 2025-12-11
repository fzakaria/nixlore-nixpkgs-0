From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] docs: gitlab-runner with example & VM test (shell-runner & podman-runner)
Date: Thu, 11 Dec 2025 07:58:51 +0000
Message-ID: <441161.c3640701162@nixpkgs.nixlore.dev>
In-Reply-To: <441161@nixpkgs.nixlore.dev>
References: <441161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441161#issuecomment-3640701162
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 : I reduced the amount of stuff in the auxillary container config files.
Would be great if we could merge this PR soon since IMO this is an improvement to the status quo with gitlab/gitlab-runner and its docs etc. **and also to the fact that now there are tests!**
Thanks for a rereview. The Gitlab Runner podman executor only runs on x86_64-linux for simplicity and the image pulling in the tests.
