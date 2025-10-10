From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lasuite-meet: make `settings` lazy!
Date: Fri, 10 Oct 2025 13:39:47 +0000
Message-ID: <450327.r3323589222@nixpkgs.nixlore.dev>
In-Reply-To: <450327@nixpkgs.nixlore.dev>
References: <450327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450327#pullrequestreview-3323589222
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Seems there is a merge conflict now~ otherwise Lgtm. 

I think freeformType could always be lazyAttrsOf to allow for partial evaluation, otherwise this would mask the whole settings attribute in case of errors in sub-attributes
