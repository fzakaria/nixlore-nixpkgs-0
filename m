From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastcan: init at 0.5.0
Date: Tue, 16 Dec 2025 08:08:45 +0000
Message-ID: <471049.c3659305057@nixpkgs.nixlore.dev>
In-Reply-To: <471049@nixpkgs.nixlore.dev>
References: <471049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471049#issuecomment-3659305057
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe try adding `writableTmpDirAsHomeHook` to `nativeCheckInputs`. Otherwise, we will have to disable the sandbox.

Thanks @GaetanLepage !

I found the related issue https://github.com/NixOS/nixpkgs/issues/255262 for `pytest`,  and I have added `output` directory for pytest to `$HOME` and it seems to work.
