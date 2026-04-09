From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos: allow core modules to be evaluated more independently.
Date: Thu, 09 Apr 2026 13:16:00 +0000
Message-ID: <507676.c4214502664@nixpkgs.nixlore.dev>
In-Reply-To: <507676@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676#issuecomment-4214502664
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon re-visiting the default values, I updated 4 of the options to another pattern in order to properly handle their dynamic defaults more properly. The original approach was to simplistic here and would have yielded wrong defaults on (some) arm64 platforms or with the scripted initrd.
