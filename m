From: "VTimofeenko" <VTimofeenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snowflake-cli: 3.11.0 -> 3.13.1
Date: Fri, 12 Dec 2025 01:51:38 +0000
Message-ID: <445841.c3644555169@nixpkgs.nixlore.dev>
In-Reply-To: <445841@nixpkgs.nixlore.dev>
References: <445841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445841#issuecomment-3644555169
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You should put it in PATH instead and replace python -m pip with pip.
> Or even better, patch the source to hardcode the path to the pip executable here.

I'd prefer to minimize the amount of patches in the nixpkgs package. Based on my experience with the upstream project, I kinda know where `pip` usages might be hiding today, but new places might appear later and will be broken in surprising ways without the patch.

Without that patch, what is required to have this PR merged?
