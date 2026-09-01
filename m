From: "chemonke" <chemonke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.ydata-profiling
Date: Tue, 01 Sep 2026 18:34:11 +0000
Message-ID: <542765.c5498589168@nixpkgs.nixlore.dev>
In-Reply-To: <542765@nixpkgs.nixlore.dev>
References: <542765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542765#issuecomment-5498589168
X-GitHub-Login: chemonke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ydata-profiling/fg-data-profiling repo has been dormant since late 2025. Apparently [the company was sold](https://kpmg.com/us/en/media/news/kpmg-accelerates-ai-strategy-with-ydata.html). 
I think this should be removed or marked broken, at least until the upstream repo shows signs of life.

Update: There's a new commit in the repo that implements python 3.14 compatibility. I got it to work with pandas 3.0 with some  changes using the migration guide, but I will need to do some testing for non-nixos environments before I create a PR upstream

Update: PR https://github.com/Data-Centric-AI-Community/fg-data-profiling/pull/1865 opened as draft. Waiting for their CI to run before I open a PR to nixpkgs.
