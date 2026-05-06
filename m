From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd/tpm2: add pcrphase services
Date: Wed, 06 May 2026 15:13:22 +0000
Message-ID: <491564.c4389471366@nixpkgs.nixlore.dev>
In-Reply-To: <491564@nixpkgs.nixlore.dev>
References: <491564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491564#issuecomment-4389471366
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would just unconditionally include these tbh; not even make it an enable option.

I decided to add an enable option, as this change could break some setups which already rely on these PCR values.
