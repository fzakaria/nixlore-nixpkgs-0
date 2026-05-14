From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/bazarr: add settings option
Date: Thu, 14 May 2026 10:21:09 +0000
Message-ID: <519655.c4449792957@nixpkgs.nixlore.dev>
In-Reply-To: <519655@nixpkgs.nixlore.dev>
References: <519655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519655#issuecomment-4449792957
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way to make this handle secrets? Similarly to how the Immich module can handle them through `._file` in the `settings` attr.
Perhaps we'd have to mess with systemd-credentials and a script running before bazarr, since I don't see a way to get dynaconf to read a value from a file directly.

Also, I was looking through Dynaconf's configuration, and it seems there can be more than one config file: https://www.dynaconf.com/configuration/#settings_file-or-settings_files
Not sure if this is something we should explore instead of using env variables. Thoughts?

I'll be doing more testing later also to check on what @rhoriguchi mentioned.
