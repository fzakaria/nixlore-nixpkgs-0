From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deal: skip missing docstring-parser tests
Date: Wed, 21 Oct 2026 15:02:01 +0000
Message-ID: <576491.c6319227807@nixpkgs.nixlore.dev>
In-Reply-To: <576491@nixpkgs.nixlore.dev>
References: <576491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576491#issuecomment-6319227807
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @limwa can you fix the failure `python313Packages.deal`?

I'll check what's happening, but it's weird because it failed due to a dependency,nnot the build itself. Maybe a dependency is failing on `master`?
