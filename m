From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: systemd-portabled does not look in /usr/lib/systemd/system of images
Date: Tue, 27 Oct 2026 03:10:30 +0000
Message-ID: <514579.c6432786137@nixpkgs.nixlore.dev>
In-Reply-To: <514579@nixpkgs.nixlore.dev>
References: <514579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514579#issuecomment-6432786137
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve been meaning to get this fixed by just keeping the /usr/lib path, though maybe a better solution is to have our systemd path patch create both a “nixos path” and a “container path”.
