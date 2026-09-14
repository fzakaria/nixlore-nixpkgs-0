From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegram-desktop: Crashes when other people start their cameras during video calls
Date: Mon, 14 Sep 2026 23:28:37 +0000
Message-ID: <563356.c5672234859@nixpkgs.nixlore.dev>
In-Reply-To: <563356@nixpkgs.nixlore.dev>
References: <563356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563356#issuecomment-5672234859
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely due to tg_owt built with the wrong ffmpeg version, fix incoming.
