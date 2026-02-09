From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unpaper: Depend on a barebone version of ffmpeg to reduce closure size
Date: Mon, 09 Feb 2026 18:28:19 +0000
Message-ID: <488736.c3873263066@nixpkgs.nixlore.dev>
In-Reply-To: <488736@nixpkgs.nixlore.dev>
References: <488736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488736#issuecomment-3873263066
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > A bit off topic but why is unpaper a direct dependency of paperless-ngx? I can't find a reference to it in its source code and ocrmypdf hard codes the path to the executable.
> 
> Probably that's why: https://docs.paperless-ngx.com/configuration/#PAPERLESS_OCR_CLEAN

But that just sets the appropriate flag for OCRmyPDF: https://github.com/paperless-ngx/paperless-ngx/blob/v2.20.6/src/paperless/config.py#L71
