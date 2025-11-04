From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat-uos: fix build and 4.0.1.12 -> 4.1.0.12
Date: Tue, 04 Nov 2025 05:08:06 +0000
Message-ID: <458335.c3483878064@nixpkgs.nixlore.dev>
In-Reply-To: <458335@nixpkgs.nixlore.dev>
References: <458335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458335#issuecomment-3483878064
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Builds on x86_64-linux. Cannot run:
> 
> ```
> /nix/store/xzgk700c8qwj2plg5nr4akzrclhmhyky-wechat-uos-4.1.0.12/opt/apps/com.tencent.wechat/files/wechat: error while loading shared libraries: libgssapi_krb5.so.2: cannot open shared object file: No such file or directory
> ```

Also reproduced on my machine. Looks like adding `krb5` to `wechat-uos-runtime` fix the problem
