From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _cuda.lib.allowUnfreeCudaPredicate: handle compound licenses
Date: Thu, 13 Aug 2026 10:36:58 +0000
Message-ID: <550208.c5279241702@nixpkgs.nixlore.dev>
In-Reply-To: <550208@nixpkgs.nixlore.dev>
References: <550208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550208#issuecomment-5279241702
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Side tangent: maybe a bit ranty/frustrated.
TBH: We have `config.allowlistedLicenses` to allow specific licenses, without allowing all other unfree licenses, so why does CUDA need their own allowed license implementation using `config.allowPredicate` instead of just providing a simple list for `config.allowlistedLicenses`?
