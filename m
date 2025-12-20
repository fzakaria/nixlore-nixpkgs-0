From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: remove the unexpected key bindings
Date: Sat, 20 Dec 2025 01:32:37 +0000
Message-ID: <467061.c3677187871@nixpkgs.nixlore.dev>
In-Reply-To: <467061@nixpkgs.nixlore.dev>
References: <467061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467061#issuecomment-3677187871
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had `television.enable = true` and `television.enableZshIntegration = true`, and that was it. I haven't specifically added the package to local packages. CTRL+R was working. I updated my system, presumably getting the change in this branch, it stopped working. Today I added the `zle` and `bindkey` stuff above and it's working again.
