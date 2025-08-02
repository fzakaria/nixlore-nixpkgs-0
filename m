From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] ubootAppleM1: init at 2025.07
Date: Sat, 02 Aug 2025 20:00:34 +0000
Message-ID: <430267.c3146697678@nixpkgs.nixlore.dev>
In-Reply-To: <430267@nixpkgs.nixlore.dev>
References: <430267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430267#issuecomment-3146697678
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That tracks with upsteam u-boot docs which also only lists the M1 machines as supported. 

-https://docs.u-boot.org/en/latest/board/apple/m1.html

I think then we can just ship the Asahi source then and track those releases since that would be more important for users than the mainline uboot sources.
