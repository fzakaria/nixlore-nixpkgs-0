From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: continue deployment when the connection breaks during the switch
Date: Wed, 11 Mar 2026 10:50:58 +0000
Message-ID: <463029.c4038319075@nixpkgs.nixlore.dev>
In-Reply-To: <463029@nixpkgs.nixlore.dev>
References: <463029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463029#issuecomment-4038319075
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to cause multiple issues:

1. sudo FIDO PIN and password promps don't function
1. terminal is left in a weird state after the command finished
1. activation script output is printed with a lot of extra spacing in between

For the spacing, see this screenshot:
https://github.com/user-attachments/assets/4a72642d-d61d-48b6-85a5-20b4efa9cb10

I think that I fixed the first two issues in https://github.com/NixOS/nixpkgs/pull/498801 but not the spacing issue.
