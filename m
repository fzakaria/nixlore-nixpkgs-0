From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ente-auth: broken?
Date: Thu, 06 Nov 2025 10:01:54 +0000
Message-ID: <459076.c3496296599@nixpkgs.nixlore.dev>
In-Reply-To: <459076@nixpkgs.nixlore.dev>
References: <459076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459076#issuecomment-3496296599
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't want to enable gnome keyring at the ente-auth level. There are other compatible keyrings provided by the respective desktop environment modules, e.g. kwallet for KDE Plasma.
