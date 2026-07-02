From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lean4: pin cmake deps via cmake-content.json; add updateScript
Date: Thu, 02 Jul 2026 13:30:48 +0000
Message-ID: <537536.c4866279357@nixpkgs.nixlore.dev>
In-Reply-To: <537536@nixpkgs.nixlore.dev>
References: <537536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537536#issuecomment-4866279357
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was aimimg the builder to deal with when CMake wants to download something, but I was hitting reprodicibiliy issues. Perhaps I should pivot the PR to instead be Lean -> CMake, be CMake -> Lean

I was able to track a handful of packages that have a similar pattern though.

Packages Grok found out that use a similar pattern (I didn't check one by one):

- devilutionx
- nrsc5
- jami
- lovr
- libretro/melondsds
- shipwright
- sherpa-onnx
- vpkedit
- kaldi
- arrow-cpp

Where it thinks it would not fit as well:
- osqp
- gtkclipblock
- retdec
- fallout{,2}-ce
