From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: rebuild less derivations on nixpkgs/config hash changes.
Date: Mon, 24 Jul 2023 09:46:47 +0000
Message-ID: <238557.c1647578647@nixpkgs.nixlore.dev>
In-Reply-To: <238557@nixpkgs.nixlore.dev>
References: <238557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238557#issuecomment-1647578647
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so maybe a different approach that would also avoid rebuilding things that depend on the system path is to have one  `json` file per revision instead of a global one. That file will still have to rebuilt, but only that.
