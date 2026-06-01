From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: fix fwupd-efi signing script under strict shell checks
Date: Mon, 01 Jun 2026 23:18:57 +0000
Message-ID: <526918.r4405293026@nixpkgs.nixlore.dev>
In-Reply-To: <526918@nixpkgs.nixlore.dev>
References: <526918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526918#pullrequestreview-4405293026
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The correct way to fix this would be to sign all files in the array.
