From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Moving `format` to `pyproject`
Date: Sat, 18 Jul 2026 18:25:30 +0000
Message-ID: <515974.c5012413854@nixpkgs.nixlore.dev>
In-Reply-To: <515974@nixpkgs.nixlore.dev>
References: <515974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515974#issuecomment-5012413854
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Eveeifyeve This is script meant to detect incorrectly placed `env` values, which is one of the many breakage point for `__structuredAttrs`. While this is pretty much done, `__structuredAttrs` is far from being finished!
