From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] collabora-online: 24.04.13-2 -> 25.04.8-1
Date: Sun, 21 Dec 2025 13:15:29 +0000
Message-ID: <471360.c3678787245@nixpkgs.nixlore.dev>
In-Reply-To: <471360@nixpkgs.nixlore.dev>
References: <471360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471360#issuecomment-3678787245
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The line ` substituteInPlace coolwsd-systemplate-setup --replace-fail /bin/pwd pwd` should also be removed as it is also covered in https://github.com/CollaboraOnline/online/pull/12490
