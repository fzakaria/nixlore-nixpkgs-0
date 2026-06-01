From: "Wekuz" <Wekuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unpackerr: init module
Date: Mon, 01 Jun 2026 20:47:02 +0000
Message-ID: <509954.c4596386772@nixpkgs.nixlore.dev>
In-Reply-To: <509954@nixpkgs.nixlore.dev>
References: <509954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509954#issuecomment-4596386772
X-GitHub-Login: Wekuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@connor-grady 
I commited some changes, will merge with the main commit when deemed good.

Check out my comments on your suggestions.

On the `environmentFiles`, I think it should stay, as you mentioned, for extra flexibility. 
> let users just add environment files to the systemd service unit directly

I am not that experienced with neither Nix nor writing systemd services, so I don't know that such a method exists. If it's a non-hacky and somewhat widely used tactic then I'm okay with replacing `environmentFiles` with this, as both are ways that don't depend on the underlying application.
