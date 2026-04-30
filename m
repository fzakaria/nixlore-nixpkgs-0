From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python2Packages.buildPytonPackage: restructure with lib.extendMkDerivation
Date: Thu, 30 Apr 2026 01:26:23 +0000
Message-ID: <481423.c4348889585@nixpkgs.nixlore.dev>
In-Reply-To: <481423@nixpkgs.nixlore.dev>
References: <481423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481423#issuecomment-4348889585
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why don't we drop `python2Packages.buildPythonPackage` instead?
It's time to either inline everything into resholve or get rid of it entirely.
