From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] newsboat: fix build on darwin, use mkDerivation/cargoSetupHook
Date: Fri, 17 Oct 2025 07:29:49 +0000
Message-ID: <449525.r3348663023@nixpkgs.nixlore.dev>
In-Reply-To: <449525@nixpkgs.nixlore.dev>
References: <449525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449525#pullrequestreview-3348663023
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overall looks good and nice work @nekowinston 👏 . I'm not sure why the switch from `rustPlatform.buildRustPackage ` to `stdenv.mkDerivation` is necessary, mind adding more context to better my understanding, @nekowinston?
