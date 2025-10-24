From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qtbase - materialgram & telegram-desktop & more packages on darwin
Date: Fri, 24 Oct 2025 08:50:40 +0000
Message-ID: <455059.c3441907060@nixpkgs.nixlore.dev>
In-Reply-To: <455059@nixpkgs.nixlore.dev>
References: <455059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455059#issuecomment-3441907060
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The metaAvailableOn does not work well with broken. Maybe we should change Wayland to no longer include Darwin in meta.platforms
