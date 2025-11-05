From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] boringssl: refactor, add maintainers
Date: Wed, 05 Nov 2025 12:01:36 +0000
Message-ID: <453894.c3490823441@nixpkgs.nixlore.dev>
In-Reply-To: <453894@nixpkgs.nixlore.dev>
References: <453894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453894#issuecomment-3490823441
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the `cmakeFlags` as the cmake setup hook already defaults to the ninja generator when ninja is present, and aarch64-linux builds fine now without unsetting `CMAKE_OSX_ARCHITECTURES`.
