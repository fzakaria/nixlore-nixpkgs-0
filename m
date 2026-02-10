From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pascube: 1.5.1 -> 1.7.0
Date: Tue, 10 Feb 2026 22:45:43 +0000
Message-ID: <481889.r3782017046@nixpkgs.nixlore.dev>
In-Reply-To: <481889@nixpkgs.nixlore.dev>
References: <481889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481889#pullrequestreview-3782017046
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It fails to build on `aarch64-linux` with the following error:

```
Error: ppcx64 can't be executed, error message: Failed to execute "ppcx64", error code: 127
Error: (lazarus) Compile Project, CPU: x86_64, Target: /build/source/pascube: stopped with exit code 1
Info: (lazarus) [TCompiler.Compile] end
Error: (lazbuild) Failed compiling of project "/build/source/pascube.lpi"
```
