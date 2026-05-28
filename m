From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchPnpmDeps,pnpmConfigHook: drop pnpmWorkspace migration guards
Date: Thu, 28 May 2026 22:36:28 +0000
Message-ID: <519799.r4385266584@nixpkgs.nixlore.dev>
In-Reply-To: <519799@nixpkgs.nixlore.dev>
References: <519799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519799#pullrequestreview-4385266584
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with removing this, we put this throw there in October 2024, after 3 release cycles out-of-tree packages should've migrated. Diff LGTM

Please use Assisted-by in your commit message, see https://github.com/NixOS/nixpkgs/blob/b142415a682650cd4e43a0a0239ef1784235f39a/CONTRIBUTING.md#transparency
