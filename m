From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arti: 1.6.0 -> 1.7.0, enable `full` feature
Date: Wed, 12 Nov 2025 18:13:55 +0000
Message-ID: <460918.c3523287104@nixpkgs.nixlore.dev>
In-Reply-To: <460918@nixpkgs.nixlore.dev>
References: <460918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460918#issuecomment-3523287104
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spoke to upstream. They mentioned that the primary downsides of `full` are increased memory usage while building and a somewhat increased binary size, which shouldn't be a huge deal. Thus, I think we should turn on this feature by default. I've added a commit to do that, but can revert if folks think we should.

I would appreciate a build from someone who has access to a Darwin machine, just to make sure tests pass. I had to disable CLI tests due to security checks which didn't pass inside the Nix build sandbox, and I'm not sure whether a different platform will show any other issues.
