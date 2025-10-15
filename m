From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 25.05 allows max 100 users
Date: Wed, 15 Oct 2025 16:31:16 +0000
Message-ID: <437870.c3407334056@nixpkgs.nixlore.dev>
In-Reply-To: <437870@nixpkgs.nixlore.dev>
References: <437870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437870#issuecomment-3407334056
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This not only fails if you have a 100 users on a server. But if you installed an removed 100 users over the lifetime of a server.  NixOS tries to not reuse UIDs if you remove a user and then add another one. So you can run into this quite quickly :/
