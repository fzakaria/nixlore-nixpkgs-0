From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-themes-extra: drop gtk2, clean up derivation
Date: Wed, 15 Oct 2025 12:18:27 +0000
Message-ID: <452092.c3406122152@nixpkgs.nixlore.dev>
In-Reply-To: <452092@nixpkgs.nixlore.dev>
References: <452092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452092#issuecomment-3406122152
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition to removing the `gtk-2.0` themes, this also removes

```
./lib/gtk-2.0/2.10.0/engines/libadwaita.so
./lib/gtk-2.0/2.10.0/engines/libadwaita.la
```

and I'm not sure what effect the removal will have at runtime for dependents.
