From: "Skeome" <Skeome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.13-pyliblo3
Date: Thu, 11 Sep 2025 11:42:32 +0000
Message-ID: <437077.c3280147213@nixpkgs.nixlore.dev>
In-Reply-To: <437077@nixpkgs.nixlore.dev>
References: <437077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437077#issuecomment-3280147213
X-GitHub-Login: Skeome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

long(value) needs to be changed to int(value) since long was removed in python
