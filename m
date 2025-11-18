From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyfa: 2.64.2 -> 2.65.0
Date: Tue, 18 Nov 2025 13:58:46 +0000
Message-ID: <462629.c3547765362@nixpkgs.nixlore.dev>
In-Reply-To: <462629@nixpkgs.nixlore.dev>
References: <462629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462629#issuecomment-3547765362
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In theory there shouldnt be any reason it wouldn't work. It's a Python application after all. So the only architecture specific code in it would be from compiled dependencies used as python libraries. But I don't know if it even uses any of those that aren't arm compatible.
