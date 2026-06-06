From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kilo: init at 7.3.40; kilocode-cli: drop package
Date: Sat, 06 Jun 2026 14:18:22 +0000
Message-ID: <515146.c4639155529@nixpkgs.nixlore.dev>
In-Reply-To: <515146@nixpkgs.nixlore.dev>
References: <515146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515146#issuecomment-4639155529
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why rename kilocode-cli into kilocode? 

Because that's what upstream did, I thought at the time. Looks like upstream packages it as `kilo` though https://github.com/Kilo-Org/kilocode/blob/main/nix/kilo.nix

>Most people probably think "kilocode" refers to the VS Code extension.

We have a package set specifically for vs code extensions
