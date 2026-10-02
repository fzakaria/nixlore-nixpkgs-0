From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: disable reexec when using --store-path
Date: Fri, 02 Oct 2026 15:09:39 +0000
Message-ID: <567871.c5955339570@nixpkgs.nixlore.dev>
In-Reply-To: <567871@nixpkgs.nixlore.dev>
References: <567871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567871#issuecomment-5955339570
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have no strong knowledge of implementation, but fwiw this has bit me before several times so i would very much appreciate some form of this

and the diff and such look very reasonable to me here (though it might be worth adding "implies --no-reexec" or some such statement to the docs for --store-path)
