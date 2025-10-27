From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [kernel] 6.17.3: using kernel 6.17.3 makes my system gradually slowdown/freeze over time
Date: Mon, 27 Oct 2025 08:01:40 +0000
Message-ID: <455594.c3449961179@nixpkgs.nixlore.dev>
In-Reply-To: <455594@nixpkgs.nixlore.dev>
References: <455594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455594#issuecomment-3449961179
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> .nix file with nixd running in neovim

Nixd LSP has some trouble evaluating large files, like all-packages.nix on Nixpkgs for instance. 

Also, it seems you are running a sched ext scheduler? Could you try disabling it and see if that fixes the issue?
