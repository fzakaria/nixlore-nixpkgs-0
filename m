From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.9.3 -> 0.9.4
Date: Sun, 19 Oct 2025 10:00:32 +0000
Message-ID: <453412.c3419542023@nixpkgs.nixlore.dev>
In-Reply-To: <453412@nixpkgs.nixlore.dev>
References: <453412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453412#issuecomment-3419542023
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @mathmul, the PR is not merged to master because it causes mass rebuilds, which you can learn more at https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#staging.

Since it's pretty hard to test if a package can be built on staging, I typically cherry-pick the patch to master and build there.  If you did a build on staging, feel free to share by leaving a review on the PR, be it success (approval) or failure (request changes).
