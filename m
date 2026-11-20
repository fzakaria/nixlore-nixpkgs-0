From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bootstrap GHC from source
Date: Fri, 20 Nov 2026 23:29:31 +0000
Message-ID: <503150.c7053185681@nixpkgs.nixlore.dev>
In-Reply-To: <503150@nixpkgs.nixlore.dev>
References: <503150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503150#issuecomment-7053185681
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My one concern with andrea's boot chain is that it is rather long (14 versions of GHC) and would need to be rebuilt any time the `stdenv` or one of the few dependencies is updated. A shorter chain would be very welcome there.

I have seen the idea of freezing the dependencies of long boot chains floated before, but I don't know how well that would work in practice. It may be worth trying if the chain cannot easily be improved.
