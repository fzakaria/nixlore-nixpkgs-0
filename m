From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nordvpn: make more secure and robust
Date: Tue, 08 Sep 2026 13:50:01 +0000
Message-ID: <547437.rc3958589003@nixpkgs.nixlore.dev>
In-Reply-To: <547437.rc3944833928@nixpkgs.nixlore.dev>
References: <547437@nixpkgs.nixlore.dev> <547437.rc3944833928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547437#discussion_r3958589003
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nordvpn.md b/nixos/modules/services/networking/nordvpn.md

Oh, very cool. Thank you for pointing this out. ~~I intend to include the following changes in the *next* pr (for meshnet):~~

~~Additionally, others may *only* want to update the `unstable` commit for `nordvpn` package and therefore might miss the new firewall change, making the proposed documentation changes premature.~~

~~I therefore think it more appropriate to move the proposed documentation changes to the *next* pr (which would include meshnet).~~

Edit: oops, I confused my local setup with unstable. Sounds good.
