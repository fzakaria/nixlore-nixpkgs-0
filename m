From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] animeko: drop
Date: Sat, 06 Sep 2025 15:35:14 +0000
Message-ID: <435204.c3262432478@nixpkgs.nixlore.dev>
In-Reply-To: <435204@nixpkgs.nixlore.dev>
References: <435204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435204#issuecomment-3262432478
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to clearify:
> 
> We, as the upstream, did not say "The upstream of this software does not want the application to be released on app stores." We have never made such a statement.

In https://github.com/open-ani/animeko/issues/580#issuecomment-2646349375 (archived [here](https://web.archive.org/web/20250906152138/https://github.com/open-ani/animeko/issues/580)):

> 弹弹 play 希望我们尽可能保护 key 避免被滥用, 现在是允许 APP 里写 key 然后打包起来的, 更推荐我们用服务器转发. 我们必须遵守弹弹 play 的使用协议, 因此我不能授权把 key 提交给 f-droid 公开仓库.
> 
> 虽然很感谢你的帮助, 但现在可能只能等弹幕服务改为 ani 服务器转发的时候 (届时客户端不需要 key) 才适合发布.

and https://github.com/open-ani/animeko/pull/1308#issuecomment-2748418557 (archived [here](https://web.archive.org/web/20250906145421/https://github.com/open-ani/animeko/pull/1308)):

> 现在没整发布主要是因为还有别的很多更重要的事情要做。F-Droid 要求太高（需要它去构建），需要我们做弹幕转发，这就涉及到很多复杂问题（开发，服务器带宽成本，运维，规范化等）。

You explicitly didn't want animeko to be released on F-Droid without enabling server forwarding, in order to protect the dandanplay API key from abuse. Yet in Nixpkgs, animeko is packaged with:

https://github.com/NixOS/nixpkgs/blob/48702740b8a52e336cef7dea671c02e278cdc8e6/pkgs/by-name/an/animeko/package.nix#L95-L96

Where I believe the reasoning of @qzylinra stems from.
