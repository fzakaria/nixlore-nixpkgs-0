From: "fdeitylink" <fdeitylink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: forced unavoidable update when launching on aarch64-darwin
Date: Thu, 22 Oct 2026 23:33:52 +0000
Message-ID: <576234.c6353668057@nixpkgs.nixlore.dev>
In-Reply-To: <576234@nixpkgs.nixlore.dev>
References: <576234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576234#issuecomment-6353668057
X-GitHub-Login: fdeitylink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, it still occurs e.g. when using `nix run nixpkgs#discord`.

If there's no way to make Darwin use the old updater, then I have a fix written which uses the webserver idea mentioned earlier, which I could make a draft PR for soon. It would also be possible to make the Linux variant use the new updater, for consistency between the two package versions.
