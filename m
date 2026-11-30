From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/telegraf: pkgs.formats.toml in 26.11 generates TOML that Telegraf rejects
Date: Mon, 30 Nov 2026 21:02:32 +0000
Message-ID: <595743.c7291832643@nixpkgs.nixlore.dev>
In-Reply-To: <595743@nixpkgs.nixlore.dev>
References: <595743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595743#issuecomment-7291832643
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

toml supports multiline strings, as per the specification: https://toml.io/en/v1.1.0#string. so i would *assume* this is a telegraf issue.

the spec explicitly says
> You can write a quotation mark, or two adjacent quotation marks, anywhere inside a multi-line basic string. They can also be written just inside the delimiters.
