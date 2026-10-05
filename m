From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mph-2b-damase: mark unfree due to no license
Date: Mon, 05 Oct 2026 19:55:16 +0000
Message-ID: <562147.c6001904436@nixpkgs.nixlore.dev>
In-Reply-To: <562147@nixpkgs.nixlore.dev>
References: <562147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562147#issuecomment-6001904436
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you looked at the font file metadata? It literally contains «Copyright» attribute with value «public domain»

Thank you for pointing that out! I didn't know that ttf files can have metadata like this; you learn something new every day. I put up a fix in #570604.
