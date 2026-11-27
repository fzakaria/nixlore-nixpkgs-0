From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] common-updater/update-source-version: split an error case
Date: Fri, 27 Nov 2026 00:36:57 +0000
Message-ID: <593910.c7206608011@nixpkgs.nixlore.dev>
In-Reply-To: <593910@nixpkgs.nixlore.dev>
References: <593910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593910#issuecomment-7206608011
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I misinterpreted the escaping. Then it is good. I thought it was for escaping in Nix string, but it is for escaping in `sed` regex.
