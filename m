From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vaultwarden: Allow multiple environment files
Date: Wed, 01 Oct 2025 11:38:50 +0000
Message-ID: <446345.c3355923572@nixpkgs.nixlore.dev>
In-Reply-To: <446345@nixpkgs.nixlore.dev>
References: <446345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446345#issuecomment-3355923572
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't like making it more complicated for the normal use case (of a single file). I suggest you keep the option name and make its type `either path (listOf path)`.

Turns out `either path (listOf path)` does not allow `null` anymore, so it's `nullOr (either path (listOf path))`. Not beautiful, but rare (to direct-translate a German saying). Works now.
