From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-app: init at 1.1.2
Date: Tue, 04 Aug 2026 07:11:27 +0000
Message-ID: <547419.c5175758940@nixpkgs.nixlore.dev>
In-Reply-To: <547419@nixpkgs.nixlore.dev>
References: <547419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547419#issuecomment-5175758940
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > can't launch it in aarch64-linux but could be my systems' config
> > > Could not create default EGL display: EGL_BAD_PARAMETER. Aborting...
>
> Unfortunately, I don't have a physical aarch64-linux to test this change. 🤕
>
> Do you have the complete stack trace of the error?

I am able to run this on my Orion O6 (aarch64) device:
```nix
NIXPKGS_ALLOW_UNFREE=1 nix run --impure -L 'github:NixOS/nixpkgs?ref=pull/547419/head#github-copilot-app'
```
https://github.com/user-attachments/assets/a20b5e94-8e3d-491c-9391-532a01af925e
