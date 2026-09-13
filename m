From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openbao: declarative plugin does not work well with NixOS
Date: Sun, 13 Sep 2026 19:53:06 +0000
Message-ID: <513847.c5655702679@nixpkgs.nixlore.dev>
In-Reply-To: <513847@nixpkgs.nixlore.dev>
References: <513847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513847#issuecomment-5655702679
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this issue is mostly resolved with the following: 
- https://github.com/openbao/openbao/pull/3759
- https://github.com/openbao/openbao/pull/3910 
- [`BindReadOnlyPaths`](https://github.com/NixOS/nixpkgs/pull/562994/changes/3160a35d9db69115bd1d10a900bb1639fbd63070#diff-3580572e3a2c33298d3c96b8590f0485960229b4187d117e3d106fc2aaab0af3R161-R165) + [`plugin_directory`](https://github.com/NixOS/nixpkgs/pull/562994/changes/3160a35d9db69115bd1d10a900bb1639fbd63070#diff-3580572e3a2c33298d3c96b8590f0485960229b4187d117e3d106fc2aaab0af3R121)
- [`-plugin-version=latest`](https://github.com/NixOS/nixpkgs/pull/562994/changes#diff-3580572e3a2c33298d3c96b8590f0485960229b4187d117e3d106fc2aaab0af3R102-R104)
