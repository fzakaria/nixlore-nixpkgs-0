From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: override lua version of lux-cli
Date: Mon, 10 Nov 2025 07:04:50 +0000
Message-ID: <460158.c3509756145@nixpkgs.nixlore.dev>
In-Reply-To: <460158@nixpkgs.nixlore.dev>
References: <460158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460158#issuecomment-3509756145
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use Lux with any Lua version even if it's been built with Lua 5.4.
The Lua interpreter you build Lux with is just used to be able to load Lua files (like RockSpecs).
For building Lua projects, Lux uses pkg-config to detect a Lua library installation.
