From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Mon, 07 Sep 2026 23:23:00 +0000
Message-ID: <557896.c5576640135@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#issuecomment-5576640135
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is that the only missing one?

```
>  plutil
plutil: error while loading shared libraries: libFoundationEssentials.so: cannot open shared object file: No such file or directory

>  ldd $(command -v plutil) | grep 'not found'
	libFoundationEssentials.so => not found
	libFoundationInternationalization.so => not found
	libswiftDispatch.so => not found
	libFoundationEssentials.so => not found
	libFoundationInternationalization.so => not found
	libswiftDispatch.so => not found
```

Apart from this binary, on Linux everything seems fine. (Except the subcommand issue, see inline.)
