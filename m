From: "DrymarchonShaun" <DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Sat, 07 Feb 2026 19:03:23 +0000
Message-ID: <487045.c3865108711@nixpkgs.nixlore.dev>
In-Reply-To: <487045@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#issuecomment-3865108711
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we want to go off existing precedent, integration into the steam package like the [discord package does with vencord](https://github.com/NixOS/nixpkgs/blob/4e7c73855a5d6e8302954be83de625a289cb0b8e/pkgs/applications/networking/instant-messengers/discord/linux.nix#L65) might also be a possibility? Positive side effect being that it wouldn't require the use of the steam module to easily enable it (instead just overriding the steam package)
