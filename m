From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cobang: 2.8.0 -> 2.11.1
Date: Tue, 20 Oct 2026 20:36:37 +0000
Message-ID: <572085.c6300923327@nixpkgs.nixlore.dev>
In-Reply-To: <572085@nixpkgs.nixlore.dev>
References: <572085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572085#issuecomment-6300923327
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > New build time dep on `rsvg-convert` binary.
> 
> Okay, I believe I have check all the features and I did not encounter rsvg-convert as a missing package, what is it used for?

Here: https://github.com/hongquan/CoBang/blob/f0f9e1d27c6a443257af93e8b47f91178ebfa197/data/meson.build#L18, for converting the icon.
