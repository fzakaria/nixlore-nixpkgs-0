From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] glycin-thumbnailer: init at 2.1.1
Date: Sat, 30 May 2026 00:44:01 +0000
Message-ID: <503377.r4393764289@nixpkgs.nixlore.dev>
In-Reply-To: <503377@nixpkgs.nixlore.dev>
References: <503377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503377#pullrequestreview-4393764289
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

small nitpicks but otherwise this LGTM :)

I see glycin-thumbnailer is part of default Fedora GNOME / GNOME OS, so I guess we should add this to our `nixos/gnome` `services.gnome.core-apps`? Do you know if Nautilus would already make use of this if we just add it to `environment.systemPackages`?

Reviewed-by: nekowinston <nekowinston@users.noreply.github.com>
