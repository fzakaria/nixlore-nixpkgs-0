From: "megapixel-code" <megapixel-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kitty: Requiring confirmation to leave fresh terminal
Date: Tue, 19 May 2026 13:57:06 +0000
Message-ID: <439385.c4488489332@nixpkgs.nixlore.dev>
In-Reply-To: <439385@nixpkgs.nixlore.dev>
References: <439385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439385#issuecomment-4488489332
X-GitHub-Login: megapixel-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

like Frontear said before, in my config i just added the following :

"confirm_os_window_close 0"

> Are you sure that this is an issue with Nixpkgs' packaging and not because of kitty itself? I've seen this behaviour on other distros too, I assumed it was a config thing.
> 
> EDIT: https://sw.kovidgoyal.net/kitty/conf/#opt-kitty.confirm_os_window_close
> 
> Please confirm whether setting the above flag fixes it.
