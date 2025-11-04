From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typstfmt: drop
Date: Tue, 04 Nov 2025 15:13:16 +0000
Message-ID: <455686.c3486491459@nixpkgs.nixlore.dev>
In-Reply-To: <455686@nixpkgs.nixlore.dev>
References: <455686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455686#issuecomment-3486491459
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed that `typst-fmt` has been converted to throw in #456065 as below, do i need to modify/remove it?
> 
> ```nix
> typst-fmt = throw "'typst-fmt' has been renamed to/replaced by 'typstfmt'"; # Converted to throw 2025-10-27
> ```

yes, either change the wording or make it point to typstfmt's throw
