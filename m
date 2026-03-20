From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma-vault: can't unmount vaults because of unwrapped `fusermount`
Date: Fri, 20 Mar 2026 07:17:35 +0000
Message-ID: <501493.c4096192236@nixpkgs.nixlore.dev>
In-Reply-To: <501493@nixpkgs.nixlore.dev>
References: <501493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501493#issuecomment-4096192236
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch, I thought this was elevated via kauth, but it's evidently not.
