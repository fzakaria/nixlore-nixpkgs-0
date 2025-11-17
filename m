From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mmengine: don't test coverage
Date: Mon, 17 Nov 2025 19:35:03 +0000
Message-ID: <462382.c3543543393@nixpkgs.nixlore.dev>
In-Reply-To: <462382@nixpkgs.nixlore.dev>
References: <462382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462382#issuecomment-3543543393
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are the segfaults here or in a dependency

The mmengine package's pytestCheckPhase segfaults on x86_64-linux.
