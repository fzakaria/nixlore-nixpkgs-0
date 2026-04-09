From: "JManch" <JManch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/navidrome: dont change permissions on MusicFolder
Date: Thu, 09 Apr 2026 01:31:33 +0000
Message-ID: <502478.c4210835951@nixpkgs.nixlore.dev>
In-Reply-To: <502478@nixpkgs.nixlore.dev>
References: <502478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502478#issuecomment-4210835951
X-GitHub-Login: JManch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rules are prefixed with `:` so mode and ownership of existing directories will not be modified.
