From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] resticprofile: 0.31.0 -> 0.32.0
Date: Tue, 06 Jan 2026 23:32:28 +0000
Message-ID: <477588.c3716729144@nixpkgs.nixlore.dev>
In-Reply-To: <477588@nixpkgs.nixlore.dev>
References: <477588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477588#issuecomment-3716729144
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@croissong could you please help test if the scheduling logic still needs patching or not, as mentioned when we initially added the package: https://github.com/NixOS/nixpkgs/pull/306589#issuecomment-2209584446

I think we ended up not using `makeBinaryWrapper` anyways, so we should be fine without patching, right?
