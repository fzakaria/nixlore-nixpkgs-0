From: "Notarin" <Notarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Sat, 27 Sep 2025 17:48:37 +0000
Message-ID: <431820.c3341944953@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-3341944953
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello all, I had an epiphany.
Why must we even use `bin/`?
Windows is quite different, and correct me if I'm wrong, but is the purpose of `bin/`, and `lib/` not to mimic fs hier?
What if instead for bin and lib, instead of `bin/<name>`, we used `Program Files/<name>/<name>`, and simply put the dll in the same folder if that's how the program does it typically?
Windows is quite fundamentally different, and I'd like to throw this into the pot of ideas, unless someone has already mentioned this before.

EDIT: this would also permit using dirs in the root dir for programs that really want that distinction.
Also, just wanna make sure it's super clear I'm saying `Program Files` based on the fs hier of the `C:\` drive
