From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aider-chat: ImportError: cannot import name '_imaging' from 'PIL'
Date: Thu, 28 Aug 2025 09:44:20 +0000
Message-ID: <437839.c3232762712@nixpkgs.nixlore.dev>
In-Reply-To: <437839@nixpkgs.nixlore.dev>
References: <437839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437839#issuecomment-3232762712
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue seems to be related to aider-chat using the pillow package version for python 3.13 instead of for python 3.12
