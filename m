From: "fleaz" <fleaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frigate: validate config at build time
Date: Thu, 07 Aug 2025 15:13:51 +0000
Message-ID: <429986.c3164623591@nixpkgs.nixlore.dev>
In-Reply-To: <429986@nixpkgs.nixlore.dev>
References: <429986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429986#issuecomment-3164623591
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The other setup couldn't be build, neither with or without checkConfig enabled,

Sorry, my bad. With `checkConfig=false`, also the other host with the external paths build with this new module 👌🏻 
I didn't saw that checkConfig defaulted to true, and just commented it out to "disable" it 🙈
