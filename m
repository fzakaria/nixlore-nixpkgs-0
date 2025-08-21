From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatterino: fix git commit display
Date: Thu, 21 Aug 2025 23:11:50 +0000
Message-ID: <435434.c3212329642@nixpkgs.nixlore.dev>
In-Reply-To: <435434@nixpkgs.nixlore.dev>
References: <435434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435434#issuecomment-3212329642
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really, but imo there's not much value to the commit hash since we are building from a tag anyways.
We could propase a patch upstream to hide the commit hash and maybe display a distribution provided text instead. (e.g. "nixpkgs build")
