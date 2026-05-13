From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib/formats: use structuredAttrs instead of passAsFile
Date: Wed, 13 May 2026 16:29:36 +0000
Message-ID: <498928.c4443183198@nixpkgs.nixlore.dev>
In-Reply-To: <498928@nixpkgs.nixlore.dev>
References: <498928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498928#issuecomment-4443183198
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, can confirm that `nix build .#tests.pkgs-lib.formats` is no longer passing on `staging-next`. I'll try to figure out what changed.
