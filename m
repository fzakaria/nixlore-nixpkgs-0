From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: `wayland-client` linked in executable is incompatible with Mesa driver in NixOS
Date: Mon, 13 Oct 2025 21:07:55 +0000
Message-ID: <451770.c3399076499@nixpkgs.nixlore.dev>
In-Reply-To: <451770@nixpkgs.nixlore.dev>
References: <451770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451770#issuecomment-3399076499
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allowing version mixing is hard (for stuff that links dynamically together).  It's well known problem here.
