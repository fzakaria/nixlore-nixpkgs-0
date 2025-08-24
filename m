From: "mara004" <mara004@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.pypdfium2: 4.30.1 -> 5.0.0
Date: Sun, 24 Aug 2025 06:51:10 +0000
Message-ID: <436330.c3217888876@nixpkgs.nixlore.dev>
In-Reply-To: <436330@nixpkgs.nixlore.dev>
References: <436330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436330#issuecomment-3217888876
X-GitHub-Login: mara004
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you!

I'm not entirely sure, but the test suite failures look a bit like the version might be NaN, so [this check](https://github.com/pypdfium2-team/pypdfium2/blob/f5c1e8b39b25480cb89f8153093ee1c30a3bdf78/src/pypdfium2/internal/consts.py#L50) evaluates to false and the mappings are incomplete when compared to the bindings.
[The Readme section](https://github.com/pypdfium2-team/pypdfium2?tab=readme-ov-file#with-system-pdfium) has instructions how to fix that.

Also, the reference bindings might have been used, so maybe make sure ctypesgen is actually accessible in the build env.

I'd need to see the setup logs to be sure though.

I'm currently on mobile which is a bit tedious, but might give more feedback later.
