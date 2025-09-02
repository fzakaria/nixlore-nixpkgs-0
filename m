From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: servo
Date: Tue, 02 Sep 2025 13:18:32 +0000
Message-ID: <439547.c3245317123@nixpkgs.nixlore.dev>
In-Reply-To: <439547@nixpkgs.nixlore.dev>
References: <439547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439547#issuecomment-3245317123
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aware, but at the same time I have failed to update servo, due to a build failure of mozjs_sys, which inspects the cargo metadata and stumbles over an invalid `$cargoDeps/.cargo/config.toml` and breaks.
