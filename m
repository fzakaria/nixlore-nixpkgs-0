From: "sghng" <sghng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] typ2docx: init at 0.8.0; python3Packages.{saxonche, pdfservices-sdk}: init
Date: Wed, 10 Dec 2025 06:02:37 +0000
Message-ID: <467150.c3635528957@nixpkgs.nixlore.dev>
In-Reply-To: <467150@nixpkgs.nixlore.dev>
References: <467150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467150#issuecomment-3635528957
X-GitHub-Login: sghng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that someone is already using the package on NixOS, so I updated the `typ2docx` to 0.8.0 and patched the files to make it work with old `python3Packages.click` in nixpkgs.

If you're referring to the recent post in NixOS forum, it was installed via uv, so it's irrelevant I guess?

The problem with the patch is, it functions the same, but users won't see that flag in the help doc.
