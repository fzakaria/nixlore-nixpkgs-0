From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: enable more systemd sandboxing features for the services
Date: Wed, 09 Dec 2026 15:16:28 +0000
Message-ID: <488057.c7555787544@nixpkgs.nixlore.dev>
In-Reply-To: <488057@nixpkgs.nixlore.dev>
References: <488057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488057#issuecomment-7555787544
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other than the treefmt failure, this looks good. The option name/description makes it seems like the external libraries aren't accessible at all if unset, but I thought they would be read-only? Maybe I tested it wrong. I am fine leaving it like this however, seems a bit more "user-friendly" than having people figure out if they need write access or not.
