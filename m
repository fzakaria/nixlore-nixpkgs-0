From: "dunxen" <dunxen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scopehal-apps: 0-unstable-2024-09-16 -> 0.1
Date: Sun, 28 Sep 2025 05:46:29 +0000
Message-ID: <446585.c3342337876@nixpkgs.nixlore.dev>
In-Reply-To: <446585@nixpkgs.nixlore.dev>
References: <446585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446585#issuecomment-3342337876
X-GitHub-Login: dunxen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll post a nixpkgs-review once it's done, but I can already see the macOS build is failing due to this: https://github.com/ngscopeclient/scopehal-apps/blob/v0.1/src/ngscopeclient/CMakeLists.txt#L256-L262
> 
> Perhaps that whole configuration block could be patched out. Not sure if there would be more failures down the line.

Ah, that's unfortunate. I don't have a Mac handy for trying, but if you try patch it out and comment a diff if it works, then I'll update.
