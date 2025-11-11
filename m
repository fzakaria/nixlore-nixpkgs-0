From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plasma: add mobile
Date: Tue, 11 Nov 2025 06:35:04 +0000
Message-ID: <459790.c3515201385@nixpkgs.nixlore.dev>
In-Reply-To: <459790@nixpkgs.nixlore.dev>
References: <459790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459790#issuecomment-3515201385
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What exactly didn't work there?

It just doesn't appear, neither when it's enabled via `InputMethod` nor when I try to run it manually. When I try to start `maliit-server` manually I get:

```
org.maliit.framework: bool MIMPluginManagerPrivate::loadPlugin(const QDir&, const QString&) Error loading plugin from "/nix/store/vsap6lxpaw85ldax4lhc6adxkwmh7y5k-maliit-framework-2.3.0-unstable-2024-06-24/lib/maliit/plugins/libmaliit-keyboard-plugin.so" "The shared library was not found."
org.maliit.framework: No plugins were found. Stopping.
```

But not sure if it's the real cause. Also I have the same problem with phosh and its keyboard, so maybe there is something common.
