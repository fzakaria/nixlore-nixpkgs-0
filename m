From: "Elias-Graf" <Elias-Graf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naps2: 7.5.3 -> 8.2.1
Date: Tue, 26 Aug 2025 18:55:26 +0000
Message-ID: <434597.c3225355582@nixpkgs.nixlore.dev>
In-Reply-To: <434597@nixpkgs.nixlore.dev>
References: <434597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434597#issuecomment-3225355582
X-GitHub-Login: Elias-Graf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The "About" button doesn't appear to be working. I just get: "Marshaling clicked signal" in the console. Is this the same for you?
> > Probably not related to the nixpkgs PR anyway. Still, thought I'd mention it.
> 
> @Elias-Graf I too had this issue. It occurs if you do not have the Adwaita font package installed.
> 
> I am not sure if the naps2 package here should be made to provide it or not.

I personally would include it, since the program doesn't work correctly without it. But I'm not speaking with any authority here.
