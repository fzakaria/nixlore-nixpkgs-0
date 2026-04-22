From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.spectacle: fix OCR runtime loading
Date: Wed, 22 Apr 2026 09:24:15 +0000
Message-ID: <512240.c4295061463@nixpkgs.nixlore.dev>
In-Reply-To: <512240@nixpkgs.nixlore.dev>
References: <512240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512240#issuecomment-4295061463
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would maybe rather just backport [KDE/spectacle@13b0be0](https://github.com/KDE/spectacle/commit/13b0be099e7abe9bbb17b90e62c2e83afb248db7).

I reworked this PR into a backport of the upstream fix from KDE instead of keeping the packaging-side workaround.
