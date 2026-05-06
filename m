From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lufus: init at 1.0.0b1.1
Date: Wed, 06 May 2026 15:00:30 +0000
Message-ID: <511467.c4389362346@nixpkgs.nixlore.dev>
In-Reply-To: <511467@nixpkgs.nixlore.dev>
References: <511467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511467#issuecomment-4389362346
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> looks good aside from the `__structuredAttrs` but as it doesn't build without it and I have no idea what it's for it's ok :3c

`__strucutredAttrs` is required by nixpkgs-vet (new packages have to use it and it can't be removed after). what it does is explained here https://github.com/NixOS/nixpkgs/blob/ee9db9bf7385ec4c4e3af3fcca1e4b3097dffd71/doc/stdenv/stdenv.chapter.md#__structuredattrs-var-stdenv-__structuredattrs
