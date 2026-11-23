From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pymupdf: fix build for swig 4.5
Date: Mon, 23 Nov 2026 22:51:40 +0000
Message-ID: <592243.c7116268325@nixpkgs.nixlore.dev>
In-Reply-To: <592243@nixpkgs.nixlore.dev>
References: <592243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592243#issuecomment-7116268325
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bit of a hitch in moving to 2.x: The `pymupdf` repo now builds 2.x as `pymupdf-lite`.  The un-suffixed `pymupdf` on PyPi bundles in `pymupdf4llm` and `pymupdf-layout`

I think we're going to need a separate issue and PR for that migration.
