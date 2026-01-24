From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cagent: init at 1.19.0
Date: Sat, 24 Jan 2026 17:31:16 +0000
Message-ID: <479102.c3795193264@nixpkgs.nixlore.dev>
In-Reply-To: <479102@nixpkgs.nixlore.dev>
References: <479102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479102#issuecomment-3795193264
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aarch64-darwin build fails similarly. I think it'd be fine to disable that test for Darwin platforms:

```nix
doCheck = !stdenv.hostPlatform.isDarwin;
```
