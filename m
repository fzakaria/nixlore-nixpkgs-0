From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdotool: 3.20211022.1 -> 4.20260303.1 and adopt package
Date: Wed, 10 Jun 2026 14:53:36 +0000
Message-ID: <530193.c4671538696@nixpkgs.nixlore.dev>
In-Reply-To: <530193@nixpkgs.nixlore.dev>
References: <530193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530193#issuecomment-4671538696
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i see multiple paths forward

* build spacedrive from source
* downgrade xdotool for spacedrive only
* patch xdotool to make it support a soname of 3
* mark spacedrive broken
* drop spacedrive
* ~~/shrug and :shipit:~~
