From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] euphonica: add updateScript, build release profile
Date: Mon, 28 Jul 2025 22:12:49 +0000
Message-ID: <429200.c3130015784@nixpkgs.nixlore.dev>
In-Reply-To: <429200@nixpkgs.nixlore.dev>
References: <429200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429200#issuecomment-3130015784
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is already a PR to update to the latest version here: https://github.com/NixOS/nixpkgs/pull/429036

I am unsure if `buildRustPackage` is better here; the code for `stdEnv` seems simpler IMHO.
