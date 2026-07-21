From: "jfroche" <jfroche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cuda-modules: surface capability-category helpers into _cuda.db and _cuda.lib
Date: Tue, 21 Jul 2026 15:02:36 +0000
Message-ID: <532065.c5035640838@nixpkgs.nixlore.dev>
In-Reply-To: <532065@nixpkgs.nixlore.dev>
References: <532065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532065#issuecomment-5035640838
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jfroche I pushed a commit which removed the two functions claiming to be stable (which were duplicates of the same functions with an underscore in their name) since `_cuda` is unstable as a whole and we have (functionally) zero control over what we need to model from NVIDIA. Other than that, this looks good and I'm happy to merge it, if that change is okay with you!

Sorry I missed that, perfect for me
