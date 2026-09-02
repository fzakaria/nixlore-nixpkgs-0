From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: add functions to fish module
Date: Wed, 02 Sep 2026 16:49:28 +0000
Message-ID: <550580.c5513126119@nixpkgs.nixlore.dev>
In-Reply-To: <550580@nixpkgs.nixlore.dev>
References: <550580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550580#issuecomment-5513126119
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> make sure the body is always required

This is probably fine as is, given that the `value.body` attribute is accessed and will eventually throw with an error telling the user to set the option.
