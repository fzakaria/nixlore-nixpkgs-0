From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: 2.6.2 -> 2.6.3
Date: Tue, 03 Feb 2026 21:54:06 +0000
Message-ID: <486326.c3843876672@nixpkgs.nixlore.dev>
In-Reply-To: <486326@nixpkgs.nixlore.dev>
References: <486326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486326#issuecomment-3843876672
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > hash is not updated.
> 
> Yes, how do I get the actual hash? It built all right like this.

replace the hash with an empty string (`""`), and try build again, the error message would tell you the correct hash.
