From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openexr_2: Disable IlmImf test on powerpc64
Date: Tue, 31 Mar 2026 21:34:09 +0000
Message-ID: <501918.c4165733570@nixpkgs.nixlore.dev>
In-Reply-To: <501918@nixpkgs.nixlore.dev>
References: <501918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501918#issuecomment-4165733570
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`openexr_2` is marked as insecure now, and some of those rebuilt packages should now be using `openexr` instead. Rebasing to re-eval.
