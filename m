From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiv2: fix i686-linux build
Date: Fri, 04 Sep 2026 06:20:36 +0000
Message-ID: <538986.c5536560135@nixpkgs.nixlore.dev>
In-Reply-To: <538986@nixpkgs.nixlore.dev>
References: <538986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538986#issuecomment-5536560135
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[LastTest.log](https://github.com/user-attachments/files/31822040/LastTest.log)  I see lots of ENOMEM in `mmap()` calls.  The machine has around 60G available memory, so it's more likely that the 32-bit space is being too tight?
