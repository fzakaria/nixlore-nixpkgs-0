From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.skanpage: enable all tesseract languages by default
Date: Fri, 03 Jul 2026 13:06:49 +0000
Message-ID: <538089.c4876649119@nixpkgs.nixlore.dev>
In-Reply-To: <538089@nixpkgs.nixlore.dev>
References: <538089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538089#issuecomment-4876649119
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make sure I understand correctly:
Were you thinking of a nixos module for tesseract in general? So one could globally change the tesseract languages?
It would probably set TESSDATA_PREFIX in the environment and pull in the languages in this path.
