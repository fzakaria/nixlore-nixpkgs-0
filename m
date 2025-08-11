From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.135.0 -> 1.135.2
Date: Mon, 11 Aug 2025 18:45:58 +0000
Message-ID: <432878.c3176348056@nixpkgs.nixlore.dev>
In-Reply-To: <432878@nixpkgs.nixlore.dev>
References: <432878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432878#issuecomment-3176348056
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested upgrading a room to version 12 on this, works fine so far.

Note: older versions of element web would not display the "room owner" properly and would appear that the owner (creator, the one sending the tombstone/create new room event) does not have admin permissions.
