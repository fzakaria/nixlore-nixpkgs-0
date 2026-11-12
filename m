From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pythonMetadataCheckHook: also check applications and non-pyproject packages
Date: Thu, 12 Nov 2026 02:01:52 +0000
Message-ID: <586294.c6812181308@nixpkgs.nixlore.dev>
In-Reply-To: <586294@nixpkgs.nixlore.dev>
References: <586294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586294#issuecomment-6812181308
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> METADATA is unlikely to be correct if pyproject is false or null.

was something I just claimed without evidence.
I think for anything other than `format = "other"` we should probably run the check.
We should probably merge this into python-updates and then make the changes that cause the least burden.
