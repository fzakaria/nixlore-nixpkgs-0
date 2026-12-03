From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colmena: allow `makeHive` without pinning
Date: Thu, 03 Dec 2026 19:27:40 +0000
Message-ID: <597178.c7389731457@nixpkgs.nixlore.dev>
In-Reply-To: <597178@nixpkgs.nixlore.dev>
References: <597178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597178#issuecomment-7389731457
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but i'm not exactly sure if IFD is allowed in passthru or not? (should be fine i think??)

As long as it's not gonna be built by hydra it's fine.
