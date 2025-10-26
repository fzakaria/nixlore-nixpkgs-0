From: "dcunited001" <dcunited001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/programs.gnupg: doesn't add pinentry-qt to environment.systemPackages
Date: Sun, 26 Oct 2025 06:38:22 +0000
Message-ID: <455719.c3448062346@nixpkgs.nixlore.dev>
In-Reply-To: <455719@nixpkgs.nixlore.dev>
References: <455719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455719#issuecomment-3448062346
X-GitHub-Login: dcunited001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that I've restarted, `gpg-agent` is able access `pinentry-qt` via `scdaemon`. I suspect it was because the `gpg-agent` couldn't access that binary, but i'm not sure. 

I think the core of the issue is that a `pinentry` should be included when `programs.gnupg` is enabled, whether one is set for `programs.gnupg.agent.pinentry-program` or not
