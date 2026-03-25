From: "sebastianpetrovski" <sebastianpetrovski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] litellm: 1.80.0 -> 1.81.14
Date: Wed, 25 Mar 2026 04:45:19 +0000
Message-ID: <497015.c4123422674@nixpkgs.nixlore.dev>
In-Reply-To: <497015@nixpkgs.nixlore.dev>
References: <497015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497015#issuecomment-4123422674
X-GitHub-Login: sebastianpetrovski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I dont want to delay this PR further, but just a couple of thoughts.
> 
> If the tmp rules aren't helping that much and we need to change permissions via execstartpre, we might be able to use a default acl on the parent directory so that permissions are inherited correctly.
> 
> This execstartpre clutch is not ideal, but I've got a similar problem with prefect, so if I find something more elegant, I'll report back.

@happysalada yeah i agree - its not ideal - if you end up submitting a replacement pr down the road please tag me - i'd like to see it
