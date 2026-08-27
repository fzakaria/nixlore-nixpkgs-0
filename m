From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/foot: don't write settings if empty
Date: Thu, 27 Aug 2026 01:39:54 +0000
Message-ID: <556881.c5433266821@nixpkgs.nixlore.dev>
In-Reply-To: <556881@nixpkgs.nixlore.dev>
References: <556881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556881#issuecomment-5433266821
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if we do `main.includes = mkIf ...` then we get `settings = { main = {}; }` which still writes the file

with the current changes, this is fixed
https://github.com/user-attachments/assets/cf1843cd-6cbd-4402-b406-4a32cae8970a
