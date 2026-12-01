From: "quentinmit" <quentinmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/telegraf: pkgs.formats.toml in 26.11 generates TOML that Telegraf rejects
Date: Tue, 01 Dec 2026 02:33:09 +0000
Message-ID: <595743.c7298738704@nixpkgs.nixlore.dev>
In-Reply-To: <595743@nixpkgs.nixlore.dev>
References: <595743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595743#issuecomment-7298738704
X-GitHub-Login: quentinmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> toml supports multiline strings, as per the specification: https://toml.io/en/v1.1.0#string. so i would _assume_ this is a telegraf issue.
> 
> the spec explicitly says
> 
> > You can write a quotation mark, or two adjacent quotation marks, anywhere inside a multi-line basic string. They can also be written just inside the delimiters.

I agree that Telegraf is probably not compliant with the TOML spec here, but nevertheless, this manifests as a newly-broken configuration interface for NixOS users. Or were you just suggesting that this should be addressed in the `telegraf` NixOS module instead of `formats.toml`?
