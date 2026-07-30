From: "uaiqop" <uaiqop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat-uos: fix download by adding User-Agent header
Date: Thu, 30 Jul 2026 08:03:08 +0000
Message-ID: <542506.c5128213933@nixpkgs.nixlore.dev>
In-Reply-To: <542506@nixpkgs.nixlore.dev>
References: <542506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542506#issuecomment-5128213933
X-GitHub-Login: uaiqop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 542506` Commit: `fc43878475cd978e5996a73e9d9d952ded17f404`
> ### `x86_64-linux`
> ❌ 1 package failed to build:
> 
> 
> ```
> com.tencent.wechat_4.1.1.7_amd64.deb> building '/nix/store/nhww3bp8i34lk3adclchdaa8qaiv3ia5-com.tencent.wechat_4.1.1.7_amd64.deb.drv'
> com.tencent.wechat_4.1.1.7_amd64.deb> structuredAttrs is enabled
> com.tencent.wechat_4.1.1.7_amd64.deb>
> com.tencent.wechat_4.1.1.7_amd64.deb> trying https://pro-store-packages.uniontech.com/appstore/pool/appstore/c/com.tencent.wechat/com.tencent.wechat_4.1.1.7_amd64.deb
> com.tencent.wechat_4.1.1.7_amd64.deb>   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
> com.tencent.wechat_4.1.1.7_amd64.deb>                                  Dload  Upload  Total   Spent   Left   Speed
> com.tencent.wechat_4.1.1.7_amd64.deb> 100     81 100     81   0      0     74      0   00:01   00:01              0
> com.tencent.wechat_4.1.1.7_amd64.deb> curl: (6) Could not resolve host: app-store-files.uniontech.com
> com.tencent.wechat_4.1.1.7_amd64.deb> Warning: Problem : timeout. Retrying in 1 second. 3 retries left.
> com.tencent.wechat_4.1.1.7_amd64.deb> 100     81 100     81   0      0    305      0                              0
> com.tencent.wechat_4.1.1.7_amd64.deb> curl: (6) Could not resolve host: app-store-files.uniontech.com
> com.tencent.wechat_4.1.1.7_amd64.deb> Warning: Problem : timeout. Retrying in 2 seconds. 2 retries left.
> com.tencent.wechat_4.1.1.7_amd64.deb> 100     81 100     81   0      0    306      0                              0
> com.tencent.wechat_4.1.1.7_amd64.deb> curl: (6) Could not resolve host: app-store-files.uniontech.com
> com.tencent.wechat_4.1.1.7_amd64.deb> Warning: Problem : timeout. Retrying in 4 seconds. 1 retry left.
> com.tencent.wechat_4.1.1.7_amd64.deb> 100     81 100     81   0      0    306      0                              0
> com.tencent.wechat_4.1.1.7_amd64.deb> curl: (6) Could not resolve host: app-store-files.uniontech.com
> com.tencent.wechat_4.1.1.7_amd64.deb> error: cannot download com.tencent.wechat_4.1.1.7_amd64.deb from any mirror
> ```

Thanks for your feedback!

The error indicates that DNS cannot resolve `app-store-files.uniontech.com`, which might be due to a network issue. Could you please run `dig app-store-files.uniontech.com` to check if your DNS resolves it correctly? I have run nixpkgs-review pr 542506 again and it passed on my side.
