From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deja: init at 0.2.6
Date: Thu, 21 May 2026 17:15:46 +0000
Message-ID: <522718.c4510741776@nixpkgs.nixlore.dev>
In-Reply-To: <522718@nixpkgs.nixlore.dev>
References: <522718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522718#issuecomment-4510741776
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do have some problem using the program. I followed it's homepage instruction. After putting what they want in my .zshrc
I get the following errors and I can't type anything in my terminal
> _deja_async_response:10: failed to close file descriptor 15: bad file descriptor
_deja_async_response:zle:13: No handler installed for fd 15

I don't know if it's me missusing the package or the thing being broken.


Edit: it was zsh-autocomplete that was interfering with deja.
You must set in your home-manager zsh config
`programs.zsh.autosuggestion.enable = false``
