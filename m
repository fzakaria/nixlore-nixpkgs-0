From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] checkBinaryArchHook: init
Date: Tue, 02 Dec 2025 17:35:45 +0000
Message-ID: <467183.c3603221049@nixpkgs.nixlore.dev>
In-Reply-To: <467183@nixpkgs.nixlore.dev>
References: <467183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467183#issuecomment-3603221049
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not my domain, so please point out if I'm missing something obvious, but since this is looks to be a sanity check and things are really wrong if it's failing, shouldn't this be the default for every relevant build instead of explicitly specifying it in derivations?
