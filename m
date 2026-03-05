From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: authentik: ModuleNotFoundError: No module named 'cachetools'
Date: Thu, 05 Mar 2026 07:43:19 +0000
Message-ID: <495452.c4002984087@nixpkgs.nixlore.dev>
In-Reply-To: <495452@nixpkgs.nixlore.dev>
References: <495452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495452#issuecomment-4002984087
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like your `nixpkgs` flake input is too old and does not contain the mentioned fix. The fix was merged on 2026-02-02, while your `nixpkgs` is from 2026-01-30.
