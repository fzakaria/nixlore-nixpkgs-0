From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setserial: undrop, adopt and fix build
Date: Thu, 11 Dec 2025 20:53:05 +0000
Message-ID: <469970.c3643737955@nixpkgs.nixlore.dev>
In-Reply-To: <469970@nixpkgs.nixlore.dev>
References: <469970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469970#issuecomment-3643737955
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was originally dropped in https://github.com/NixOS/nixpkgs/pull/408365 but the reasoning isn't very good imo. Set serial is effectively "done", old yes but also likely exists in lots of scripts (this is my case). Its present and maintained in alpine, arch, debian and probably all the other distros like other old tools.
