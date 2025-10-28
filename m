From: "jolars" <jolars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.scipy-stubs: 1.16.1.0 -> 1.16.2.4, switch to uv_build
Date: Tue, 28 Oct 2025 09:03:53 +0000
Message-ID: <456289.r3387501981@nixpkgs.nixlore.dev>
In-Reply-To: <456289@nixpkgs.nixlore.dev>
References: <456289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456289#pullrequestreview-3387501981
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR, but I'm wondering if it might be doing a bit too much. I'm not sure what the policy is regarding these things, but it seems like you should create a separate PR for numpy-typing-compat, or at least leave it out of this PR since it's not a dependency. 

Maybe someone with merge rights can comment.
