From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naps2: 7.5.3 -> 8.2.1
Date: Tue, 26 Aug 2025 18:48:16 +0000
Message-ID: <434597.c3225330788@nixpkgs.nixlore.dev>
In-Reply-To: <434597@nixpkgs.nixlore.dev>
References: <434597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434597#issuecomment-3225330788
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The "About" button doesn't appear to be working. I just get: "Marshaling clicked signal" in the console. Is this the same for you?
> 
> Probably not related to the nixpkgs PR anyway. Still, thought I'd mention it.

@Elias-graf I too had this issue. It occurs if you do not have the Adwaita font package installed.

I am not sure if the naps2 package here should be made to provide it or not.

Edit: Or rather the font that GTK configures as its default font.
