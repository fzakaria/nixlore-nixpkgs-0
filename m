From: "mattdale77" <mattdale77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cups: unable to print after upgrade to 25.11, "A TLS fatal alert has been received"
Date: Tue, 23 Dec 2025 15:15:23 +0000
Message-ID: <467175.c3686990572@nixpkgs.nixlore.dev>
In-Reply-To: <467175@nixpkgs.nixlore.dev>
References: <467175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467175#issuecomment-3686990572
X-GitHub-Login: mattdale77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am experiencing similar. Anything using the system print dialog just hangs and most printing actions result in the same. I was able to print using OnlyOffice but only to a local printer. An IPP one did not work.

I suspect my fault might be different as i can run the ipptool command. But after this trying lp results in "lp: Error - The printer or class does not exist."
