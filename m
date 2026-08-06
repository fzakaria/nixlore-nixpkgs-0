From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazarus: 4.4 -> 4.8; gtk2 -> gtk3
Date: Thu, 06 Aug 2026 00:32:19 +0000
Message-ID: <549378.c5199016412@nixpkgs.nixlore.dev>
In-Reply-To: <549378@nixpkgs.nixlore.dev>
References: <549378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549378#issuecomment-5199016412
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re: failing packages — I think both are explicitly using `gtk2` so bumping the GTK version used by Lazarus is expected to break them.
