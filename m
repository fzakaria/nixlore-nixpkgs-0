From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] appimageTools: allow `override` and `overrideAppImage`
Date: Sat, 27 Jun 2026 21:57:01 +0000
Message-ID: <536109.c4822197958@nixpkgs.nixlore.dev>
In-Reply-To: <536109@nixpkgs.nixlore.dev>
References: <536109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536109#issuecomment-4822197958
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yep, nope. extendMkDerivation cant wrap buildFHSEnv

if we want to use extendMkDerivation here someone has to modernize buildFHSEnv mess first
