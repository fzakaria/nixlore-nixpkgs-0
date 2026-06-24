From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-workhorse: remove erroned attribute
Date: Wed, 24 Jun 2026 08:30:19 +0000
Message-ID: <532418.c4787351350@nixpkgs.nixlore.dev>
In-Reply-To: <532418@nixpkgs.nixlore.dev>
References: <532418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532418#issuecomment-4787351350
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm now somewhat confused. I'd say we could do both (fixing the option name+hash or removing the option). Currently at least the commit message doesn't match the change :) I'd say we can actually remove the `proxyVendor` option, we obviously don't need it
