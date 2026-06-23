From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/limine: fwupd is broken with secureboot
Date: Tue, 23 Jun 2026 13:15:41 +0000
Message-ID: <534574.c4779594588@nixpkgs.nixlore.dev>
In-Reply-To: <534574@nixpkgs.nixlore.dev>
References: <534574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534574#issuecomment-4779594588
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was fwupd.service restarted after you enabled limine?

It seems fwupd did not respect our passed efi app dir.
Can you try re-running the update?
