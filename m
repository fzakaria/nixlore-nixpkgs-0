From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] libsoup_2_4: drop
Date: Mon, 08 Jun 2026 01:09:12 +0000
Message-ID: <529295.c4644704748@nixpkgs.nixlore.dev>
In-Reply-To: <529295@nixpkgs.nixlore.dev>
References: <529295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529295#issuecomment-4644704748
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This probably also means that `cargo-tauri_1` can be dropped, since packages using it all have to also depend on `webkitgtk_4_0` + `libsoup_2_4`.
> 
> The last remaining "usage" of `cargo-tauri_1` is `alexandria`, but it has been marked broken already because of `webkitgtk_4_0` being removed.

sgtm. went ahead and dropped both.
