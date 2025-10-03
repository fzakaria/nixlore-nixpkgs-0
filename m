From: "vivax3794" <vivax3794@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wasm-bindgen-cli_0_2_104: init at 0.2.104
Date: Fri, 03 Oct 2025 22:01:24 +0000
Message-ID: <443183.c3367339877@nixpkgs.nixlore.dev>
In-Reply-To: <443183@nixpkgs.nixlore.dev>
References: <443183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443183#issuecomment-3367339877
X-GitHub-Login: vivax3794
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't have enough experience on rust+wasm to know if updating wasm-bindgen causes any issues

Updating the patch versions (which is the most common, considering we are on patch version 100+ now) should always be safe (again referring back to my earlier comment, if you consider updating the crate and cli together.)
>  It's a case of upgrading a patch version technically being breaking change unless you also update the library versions alongside it.
