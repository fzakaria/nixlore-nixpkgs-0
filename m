From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] python3: 3.13 -> 3.14
Date: Tue, 26 May 2026 16:40:56 +0000
Message-ID: <521373.c4546325771@nixpkgs.nixlore.dev>
In-Reply-To: <521373@nixpkgs.nixlore.dev>
References: <521373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521373#issuecomment-4546325771
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's time for a rebase on top of staging.

> Tensorboard 1.21 fixes setuptools compat, but we consume a wheel and it is only tagged on Git last I looked.

I can't see it on either PyPI or https://github.com/tensorflow/tensorboard/tags. Maybe we can apply https://github.com/tensorflow/tensorboard/commit/29f809f4737489912612635d9079a61f8e570bb8 as a patch?
