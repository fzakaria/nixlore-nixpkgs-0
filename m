From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sbcl 2.4.6
Date: Sat, 25 Jul 2026 00:00:21 +0000
Message-ID: <544703.c5075690408@nixpkgs.nixlore.dev>
In-Reply-To: <544703@nixpkgs.nixlore.dev>
References: <544703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544703#issuecomment-5075690408
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh right, sorry, I forgot that `strace` can't show the pending syscalls started before the attachment.

Given that SBCL 2.4.6. is an older version and should not be able to have changed behaviour recently, I am tempted to ask whether the first time this happened corresponds to an ZFS update…

@mguentner Apparently fresh pgloader has now been migrated to Clojure? Maybe this could be updated and the we can drop the old version of SBCL?
