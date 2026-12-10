From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.devpi-*: updates & broken test
Date: Thu, 10 Dec 2026 17:43:21 +0000
Message-ID: <584100.c7594988553@nixpkgs.nixlore.dev>
In-Reply-To: <584100@nixpkgs.nixlore.dev>
References: <584100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584100#issuecomment-7594988553
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210174321.XMm3GMuVZAdbgW_aMl5wduLTHG3C5tE5PHCRdeSKI30@z>

> @sarahec I don't think a revert would work, though, because the changes depend on one-another. But I can do it anyway, if you think it's cleaner, no problem. I'll also incorporate what srhb changed in #600325 as they asked.

We have an enormous number of python packages that list dependencies on specific versions of each other. But that's usually set defensively (as in "I only want to support this version combination") and they do work with that dependency relaxed.

So, single commits please, use `pythonRelaxDeps` as needed, and we'll fix incompatibilities as they arise in the future.
