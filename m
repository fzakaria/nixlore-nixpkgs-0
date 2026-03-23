From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hepuints: fix build
Date: Mon, 23 Mar 2026 15:07:11 +0000
Message-ID: <502435.c4111342955@nixpkgs.nixlore.dev>
In-Reply-To: <502435@nixpkgs.nixlore.dev>
References: <502435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502435#issuecomment-4111342955
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey and thanks for the patch. The build error clearly states that the error comes from a `pint` missing during tests! Hence `pint` should be added to `nativeCheckInputs` (fixed that already). See also the commit message - how it was modified to reference the version bump PR that triggered this failure.
