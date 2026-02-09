From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tectonic: set pname and version
Date: Mon, 09 Feb 2026 12:10:35 +0000
Message-ID: <488668.c3871348193@nixpkgs.nixlore.dev>
In-Reply-To: <488668@nixpkgs.nixlore.dev>
References: <488668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488668#issuecomment-3871348193
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! This is a common issue with all packages defined with `symlinkJoin`.

Because, in the past `symlinkJoin` didn't support `pname` & `version` arguments, only `name`.
