From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module system core concepts revision
Date: Wed, 15 Jul 2026 11:43:37 +0000
Message-ID: <536060.c4980140116@nixpkgs.nixlore.dev>
In-Reply-To: <536060@nixpkgs.nixlore.dev>
References: <536060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536060#issuecomment-4980140116
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rename *properties* to *markings*?
*`mk` = mark* seems sensible, because those functions are hardly making anything, except markings that influence the definition's handling.
That is exactly  something that a marking does, whereas a property is usually something intrinsic.
E.g. non-strictness is a *property* of a function, not something tacked on suggesting how to use a function.
