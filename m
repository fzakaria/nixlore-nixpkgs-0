From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antigravity-ide: fix agent startup on Linux
Date: Thu, 03 Dec 2026 18:30:41 +0000
Message-ID: <589441.c7388252267@nixpkgs.nixlore.dev>
In-Reply-To: <589441@nixpkgs.nixlore.dev>
References: <589441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589441#issuecomment-7388252267
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sarahec https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#overrideattrs-and-overridepythonattrs

That's for a different use case -- using `overiddeAttrs` and `overridePythonAttrs` to pin a python package at an older version (see the rest of that section). The doc needs clarification.

`overrideAttrs` is better for this use case -- you need to override one of the hooks to add behavior. Pushing that change up into the generic builder just introduces risk and complexity for everybody else.
