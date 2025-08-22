From: "c4patino" <c4patino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-script-exporter: switch to maintained fork
Date: Fri, 22 Aug 2025 13:38:32 +0000
Message-ID: <435767.c3214416910@nixpkgs.nixlore.dev>
In-Reply-To: <435767@nixpkgs.nixlore.dev>
References: <435767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435767#issuecomment-3214416910
X-GitHub-Login: c4patino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe this also requires some changes to the corresponding nixos module at `services.prometheus.exporters.script`. Minimum changes I can think of: switching config to yaml from json, allowing free form configuration in settings, and updating the config stuff and maybe also the CLI parms to match the format expected by the new version, eg the new version specifies commands as a command and args as separate config values where the old version took a single script input.

Yeah i saw those and thought that this might be a lot bigger change than i thought it would be. I'm looking through the new version to see what needs to be done. There are also tests which need to be updated as well once those are changed. At the moment this was just a wip to check that everything builds on all systems
