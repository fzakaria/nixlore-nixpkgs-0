From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ente-auth: broken?
Date: Thu, 06 Nov 2025 09:31:32 +0000
Message-ID: <459076.c3496153809@nixpkgs.nixlore.dev>
In-Reply-To: <459076@nixpkgs.nixlore.dev>
References: <459076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459076#issuecomment-3496153809
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think there is nothing to change about ente-auth for this.

Would a `programs.ente-auth.enable` option be overkill to add `services.gnome.gnome-keyring` for fixing this? The error message is not the clearest (although people should find a solution in a few web searches) and this option is not set in some other less mainstream DEs/WMs. However there's only a handful of programs that enable gnome-keyring: `geary`, `evolution-data-server`, `gcr-ssh-agent` and `firezone`.
