From: "jerrygreen" <jerrygreen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginxModules.njs: 0.8.9 -> 0.9.4; fix build with gcc15
Date: Sun, 22 Feb 2026 01:28:20 +0000
Message-ID: <476189.c3939879437@nixpkgs.nixlore.dev>
In-Reply-To: <476189@nixpkgs.nixlore.dev>
References: <476189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476189#issuecomment-3939879437
X-GitHub-Login: jerrygreen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

njs is nice, – any chance to have njs with qjs enabled?

More info: https://blog.nginx.org/blog/quickjs-engine-support-for-njs

njs with qjs has certain benefits compared to just njs, but apparently it is not supported out of the box: njs has to be built with some flags to include qjs apparently? or nginx itself has to be built with qjs flag? I am not sure. This build pipeline is arcane to me, it's not just «use `js_engine qjs` and it works» unfortunately. It says the value "qjs" is invalid:

>nginx: [emerg] invalid value "qjs" in /nix/store/...
