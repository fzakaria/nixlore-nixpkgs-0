From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.chatterbox-tts: init at 0.1.3-unstable-2026-07-21
Date: Sat, 22 Aug 2026 16:05:24 +0000
Message-ID: <554903.c5381322552@nixpkgs.nixlore.dev>
In-Reply-To: <554903@nixpkgs.nixlore.dev>
References: <554903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554903#issuecomment-5381322552
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I am not sure anymore if I want to go with chatterbox after testing it more last night. The fastapi server I wanted to use with it is not well maintained and I am now at 5+ patches to fix memory leaks and compatibility with newer torch, TF_BF16 when using with turbo and not all features are working as well as I would like, eg. the speed change always has echo. My first tests where more promising. Going to look now maybe at Kokoro and drafting this until then.
