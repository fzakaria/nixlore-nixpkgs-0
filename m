From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hatch-vcs: use finalAttrs
Date: Sat, 03 Oct 2026 01:01:06 +0000
Message-ID: <569631.c5963889834@nixpkgs.nixlore.dev>
In-Reply-To: <569631@nixpkgs.nixlore.dev>
References: <569631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569631#issuecomment-5963889834
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildPythonPackage maps doCheck to doInstallCheck and override does not work with finalAttrs in python, so this is the canonical way used in some other places already.
