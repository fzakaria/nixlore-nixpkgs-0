From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shh: 2025.7.13 -> 2025.9.22
Date: Mon, 22 Sep 2025 20:33:33 +0000
Message-ID: <445216.c3321397984@nixpkgs.nixlore.dev>
In-Reply-To: <445216@nixpkgs.nixlore.dev>
References: <445216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445216#issuecomment-3321397984
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was... Fast. To already have a PR ready After 2 hours After Release with extra features.

Anyway, looked into your changes. Firstly thanks for doing the finalattrs change i was procrastinating on.

Next, it is a great idea to add a VM test, but I don't really think it is worth it to do so for a non networked binary. We already have tests for non networked binaries in the build. Instead I think it would be better if we added tests for services that are not yet tested like web servers and openssh. We also shouldn't directly check the output but run profiling, apply profiling and then finally test the server with the auto generated config enabled.

This might be a larger issue, so I would appreciate it if you could seperate that into a new PR. 

Finally, you for your interest in co-maintaining this package (since @erdnaxe has not interacted with this project since I added it)
