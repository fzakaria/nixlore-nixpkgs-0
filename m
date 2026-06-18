From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amule: 2.3.3 -> 3.0.0; amule-cmd: init at 3.0.0
Date: Thu, 18 Jun 2026 15:38:02 +0000
Message-ID: <530259.rc3437075806@nixpkgs.nixlore.dev>
In-Reply-To: <530259@nixpkgs.nixlore.dev>
References: <530259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530259#discussion_r3437075806
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amule/plutil-replace.py b/pkgs/by-name/am/amule/plutil-replace.py
> @@ -0,0 +1,32 @@
> +#!/usr/bin/env python3

does this assume mac always comes with python3 or should it be a writePythonScriptBin with a proper shebang instead ?
