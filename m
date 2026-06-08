From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: Fails to start with immutable /etc
Date: Mon, 08 Jun 2026 07:23:15 +0000
Message-ID: <529361.c4646337486@nixpkgs.nixlore.dev>
In-Reply-To: <529361@nixpkgs.nixlore.dev>
References: <529361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529361#issuecomment-4646337486
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, but I'm not going to support this while it's still experimental and there's no plan to make it the default. 

In your specific case it may be easy, but handling the imperative case with an immutable /etc requires changing the location of the configuration files and we've just had a breaking change in 26.05.
