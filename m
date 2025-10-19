From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ksh has been archived
Date: Sun, 19 Oct 2025 10:49:17 +0000
Message-ID: <453415.c3419568214@nixpkgs.nixlore.dev>
In-Reply-To: <453415@nixpkgs.nixlore.dev>
References: <453415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453415#issuecomment-3419568214
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason for the dependency is Darwin’s locale data. @emilazy has talked about dropping it since it’s old and has caused problems before.

(If we _really_  needed ksh, there’s a source release from Apple we could package, but I’d rather not.)
