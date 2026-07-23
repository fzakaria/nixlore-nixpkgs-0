From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSEnv: enable strictDeps
Date: Thu, 23 Jul 2026 20:42:07 +0000
Message-ID: <544967.c5063221629@nixpkgs.nixlore.dev>
In-Reply-To: <544967@nixpkgs.nixlore.dev>
References: <544967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544967#issuecomment-5063221629
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the one package rebuild is from a package that set strictDeps = true in appimageTools.wrapType2 (this did nothing before this PR)

That line should be removed after enabling it by default.
