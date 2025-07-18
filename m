From: "Verity-Freedom" <Verity-Freedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Portable dependencies?
Date: Fri, 18 Jul 2025 16:37:12 +0000
Message-ID: <425977.c3090029007@nixpkgs.nixlore.dev>
In-Reply-To: <425977@nixpkgs.nixlore.dev>
References: <425977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425977#issuecomment-3090029007
X-GitHub-Login: Verity-Freedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah good then.

But I don't see the way to make dependencies portable for wt-client. It is called via torrc.txt config, not sh script. And if you try to call it via sh, there will be an error. So probably there is no way to make a global version. Sweetdogs promised to try to create a proper nix package. Maybe there is a way to interact with wt-client somehow but I don't see it. Maybe you know something more? What to do in this situation when an exe calls another exe?
