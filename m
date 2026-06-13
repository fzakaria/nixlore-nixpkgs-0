From: "adam-tj" <adam-tj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trgui-ng: Slow and not functional
Date: Sat, 13 Jun 2026 10:56:53 +0000
Message-ID: <515584.c4698320118@nixpkgs.nixlore.dev>
In-Reply-To: <515584@nixpkgs.nixlore.dev>
References: <515584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515584#issuecomment-4698320118
X-GitHub-Login: adam-tj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to solve this bug by adding `GDK_BACKEND=x11` as an environmental value. I am not sure how you'd like to proceed with this because this shouldn't be needed when running the software? For what it's worth I am running Plasma 6 on Wayland as my DE.
