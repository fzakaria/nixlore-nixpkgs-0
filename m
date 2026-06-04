From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxpwa: fix build failure with wrapper
Date: Thu, 04 Jun 2026 15:54:26 +0000
Message-ID: <525720.c4623855014@nixpkgs.nixlore.dev>
In-Reply-To: <525720@nixpkgs.nixlore.dev>
References: <525720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525720#issuecomment-4623855014
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, thanks for the explanation. I suppose a more general solution will be to add `mkdir -p "$out/${libDir}"` before `touch "$out/${libDir}/is-packaged-app"` here, right?

https://github.com/NixOS/nixpkgs/blob/3f69fac6457091ea71e3aa997f8b45b99a8d4994/pkgs/applications/networking/browsers/firefox/wrapper.nix#L415-L416
