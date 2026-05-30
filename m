From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: allow changing server db_path
Date: Sat, 30 May 2026 00:01:14 +0000
Message-ID: <525759.c4580768726@nixpkgs.nixlore.dev>
In-Reply-To: <525759@nixpkgs.nixlore.dev>
References: <525759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525759#issuecomment-4580768726
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use a bind mount on top of /var/lib/kanidm. Systemd handles dependencies on mount points extremly well.
