From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livebook: move under beam modules
Date: Thu, 21 Aug 2025 18:48:27 +0000
Message-ID: <435390.c3211718224@nixpkgs.nixlore.dev>
In-Reply-To: <435390@nixpkgs.nixlore.dev>
References: <435390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435390#issuecomment-3211718224
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it.  Thanks for explaining.

The changes look fine to me.

To test, I tried both of the below and got a working Livebook 0.16.4 on Elixir 1.18.4 and Erlang 28 (`:erlang.system_info(:otp_release)`):
- `LIVEBOOK_PORT=8082 LIVEBOOK_IFRAME_PORT=8083 nix run github:adamcstephens/nixpkgs/push-qnnurmyyykus#livebook start`
- `LIVEBOOK_PORT=8082 LIVEBOOK_IFRAME_PORT=8083 nix run github:adamcstephens/nixpkgs/push-qnnurmyyykus#beamMinimal28Packages.livebook start`

Using `beamMinimal27Packages`, I got Livebook 0.16.4 on Elixir 1.18.4 and Erlang 27:
- `LIVEBOOK_PORT=8082 LIVEBOOK_IFRAME_PORT=8083 nix run github:adamcstephens/nixpkgs/push-qnnurmyyykus#beamMinimal27Packages.livebook start`
