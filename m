From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aerosandbox: fix fetch and NeuralFoil integration
Date: Sat, 31 Oct 2026 19:02:57 +0000
Message-ID: <581453.c6547820589@nixpkgs.nixlore.dev>
In-Reply-To: <581453@nixpkgs.nixlore.dev>
References: <581453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581453#issuecomment-6547820589
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siraben this build, but tbh, i'm not sure this is enough to fix aerosandbox as a whole...

Also there is this in the build logs:

```
Check whether the following modules can be imported: aerosandbox
mkdir -p failed for path /homeless-shelter/.config/matplotlib: [Errno 13] Permission denied: '/homeless-shelter'
```
