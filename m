From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ironcalc: init at 0.7.1-unstable-2026-04-29
Date: Fri, 08 May 2026 18:50:50 +0000
Message-ID: <500348.c4409030973@nixpkgs.nixlore.dev>
In-Reply-To: <500348@nixpkgs.nixlore.dev>
References: <500348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500348#issuecomment-4409030973
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on aarch64-linux and aarch64-darwin. Some issue with pyo3 not being able to link against python.

I tried the `checkNoDefaultFeatures = true;` which is the recommended fix in https://github.com/PyO3/pyo3/issues/1800 and https://stackoverflow.com/a/71757467. No luck.
