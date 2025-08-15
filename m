From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2025-08-10
Date: Fri, 15 Aug 2025 11:53:09 +0000
Message-ID: <432489.c3191338294@nixpkgs.nixlore.dev>
In-Reply-To: <432489@nixpkgs.nixlore.dev>
References: <432489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432489#issuecomment-3191338294
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That last merge in 28cafe5795ca21bd902bba7ce83cd4909a26c7b7 broke keep-sorted in `python-packages.nix`. Not sure what the removal of all the blank lines is about, keep sorted is instructed to keep those. Looking at it. But there is also another keep-sorted instruction added, which seems very much out of place.
