From: "cronyakatsuki" <cronyakatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [kernel] 6.17.3: using kernel 6.17.3 makes my system gradually slowdown/freeze over time
Date: Mon, 27 Oct 2025 08:08:30 +0000
Message-ID: <455594.c3449981753@nixpkgs.nixlore.dev>
In-Reply-To: <455594@nixpkgs.nixlore.dev>
References: <455594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455594#issuecomment-3449981753
X-GitHub-Login: cronyakatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, it seems you are running a sched ext scheduler? Could you try disabling it and see if that fixes the issue?

Will try disabling sched ext scheduler and see how it goes from there.

As for the nixd lsp, I had opened a 30 or so lines nix file but I do have it configured to read all my nixos/home manager optios and packages from my nixos flake.

EDIT: I did try disabling scx ext scheduler while a slowdown was happening and in that instance it didn't help.
