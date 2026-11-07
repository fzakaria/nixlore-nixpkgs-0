From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellystat: init module
Date: Sat, 07 Nov 2026 08:19:08 +0000
Message-ID: <552946.c6704408618@nixpkgs.nixlore.dev>
In-Reply-To: <552946@nixpkgs.nixlore.dev>
References: <552946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552946#issuecomment-6704408618
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tebriel I believe that should cover everything you asked. using loadcredentials now, which I didn't quite know about previously, so thank you :D

I have added a test as well as I neglected to add one when I first made the module, want to make sure it all actually runs properly

(added it into the package as a second commit so that it gets run on updates and whatnot)
