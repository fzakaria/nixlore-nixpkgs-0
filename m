From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] various: replace `systemd.services.<name>.{script,preStart}` with `ExecStart{,Pre}`
Date: Fri, 31 Oct 2025 09:59:59 +0000
Message-ID: <448763.c3472240705@nixpkgs.nixlore.dev>
In-Reply-To: <448763@nixpkgs.nixlore.dev>
References: <448763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448763#issuecomment-3472240705
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As noticed on chat, all breaking changes [are restricted](https://github.com/NixOS/nixpkgs/issues/443568) now
>  2025-10-25   Restrict all breaking changes: allow only non-breaking updates and Desktop Manager changes   

so it seems to be an inappropriate time for such experiments as described in
> We probably have overlooked something minor somewhere but I don't think we will find it without merging this.
