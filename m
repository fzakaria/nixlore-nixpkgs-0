From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbao: patch to allow in-store plugin binaries
Date: Wed, 29 Apr 2026 02:16:22 +0000
Message-ID: <513848.c4340377646@nixpkgs.nixlore.dev>
In-Reply-To: <513848@nixpkgs.nixlore.dev>
References: <513848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513848#issuecomment-4340377646
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> use OCI tooling like [`crane export`](https://github.com/google/go-containerregistry/blob/main/cmd/crane/recipes.md) and pipe that into `tar --to-command=sha256sum`

TIL `crane`, I have been struggling lack of confidence with containers because I don't know how things are structured in it. Thank you so much!

I'm closing this, we can continue discussion in the referred issue.
