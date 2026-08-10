From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unifont: build from src
Date: Mon, 10 Aug 2026 05:17:45 +0000
Message-ID: <550059.c5236187739@nixpkgs.nixlore.dev>
In-Reply-To: <550059@nixpkgs.nixlore.dev>
References: <550059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550059#issuecomment-5236187739
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See grub's line
```bash
    substituteInPlace ./configure --replace '/usr/share/fonts/unifont' '${unifont}/share/fonts'
```
(the files are nested differently now)
