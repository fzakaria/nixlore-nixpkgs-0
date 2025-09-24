From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium: no way to apply local patches
Date: Wed, 24 Sep 2025 12:32:33 +0000
Message-ID: <445717.c3328193597@nixpkgs.nixlore.dev>
In-Reply-To: <445717@nixpkgs.nixlore.dev>
References: <445717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445717#issuecomment-3328193597
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicate of #276884.

Until the refactor for that is done, I'd recommend using `pkgs.applyPatches` on your `nixpkgs` input.
