From: "Eoghanmc22" <Eoghanmc22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-script-exporter: switch to maintained fork
Date: Fri, 22 Aug 2025 13:17:49 +0000
Message-ID: <435767.c3214355731@nixpkgs.nixlore.dev>
In-Reply-To: <435767@nixpkgs.nixlore.dev>
References: <435767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435767#issuecomment-3214355731
X-GitHub-Login: Eoghanmc22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this also requires some changes to the corresponding nixos module at `services.prometheus.exporters.script`. Minimum changes I can think of: switching config to yaml from json, allowing free form configuration in settings, and updating the config stuff and maybe also the CLI parms to match the format expected by the new version, eg the new version specifies commands as a command and args as separate config values where the old version took a single script input.
