From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Awesome
Date: Mon, 25 May 2026 15:24:11 +0000
Message-ID: <523345.c4535356416@nixpkgs.nixlore.dev>
In-Reply-To: <523345@nixpkgs.nixlore.dev>
References: <523345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523345#issuecomment-4535356416
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected this, as my personal some-package broke.

Find my bisetion logs in 

- `--first-parent`: https://github.com/trip-zip/somewm/issues/588#issuecomment-4527882711
- staging: https://github.com/trip-zip/somewm/issues/588#issuecomment-4534805891

So yes, it is `glib` update, see also upstream issue lgi-devs/lgi#358
