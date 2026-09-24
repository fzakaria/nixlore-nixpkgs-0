From: "c2fc2f" <c2fc2f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ktx-tools: support darwin
Date: Thu, 24 Sep 2026 06:28:29 +0000
Message-ID: <566021.c5808952070@nixpkgs.nixlore.dev>
In-Reply-To: <566021@nixpkgs.nixlore.dev>
References: <566021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566021#issuecomment-5808952070
X-GitHub-Login: c2fc2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the Git repo, they say it also supports Windows, so why not add that to this PR as well?
```nix
platforms = with lib.platforms; linux ++ darwin ++ windows;
```

Also Mingw, but I don't know how to specify it since it's not directly in `lib.platforms`
