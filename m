From: "eleinah" <eleinah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwig-studio6: init at 6.0
Date: Tue, 31 Mar 2026 17:48:14 +0000
Message-ID: <503451.c4164353934@nixpkgs.nixlore.dev>
In-Reply-To: <503451@nixpkgs.nixlore.dev>
References: <503451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503451#issuecomment-4164353934
X-GitHub-Login: eleinah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest push adds an updated `postFixup` section back to wrap the GTK helpers - I missed that initially when transitioning to using [`autoPatchelfHook`](https://ryantm.github.io/nixpkgs/hooks/autopatchelf/) since I was using the Recent Projects tab. `Open File`, `Export Audio`, and other things that call `show-file-dialog-gtk3` should work now.
