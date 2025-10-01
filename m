From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vaultwarden: Allow multiple environment files
Date: Wed, 01 Oct 2025 10:48:18 +0000
Message-ID: <446345.r3288527274@nixpkgs.nixlore.dev>
In-Reply-To: <446345@nixpkgs.nixlore.dev>
References: <446345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446345#pullrequestreview-3288527274
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't like making it more complicated for the normal use case (of a single file). I suggest you keep the option name and make its type `either path (listOf path)`.
