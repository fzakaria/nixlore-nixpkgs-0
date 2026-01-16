From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Fri, 16 Jan 2026 15:28:41 +0000
Message-ID: <446307.rc2698960978@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2698838083@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2698838083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2698960978
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -489,474 +445,432 @@ in
> [...]
> +          mkdir -p ${cfg.settings.general.config_paths.data_dir}/plugins
> +          cp -f ${cfg.package}/libexec/crowdsec/plugins/notification-dummy ${cfg.settings.general.config_paths.data_dir}/plugins/notification-dummy
> +          cp -f ${cfg.package}/libexec/crowdsec/plugins/notification-email ${cfg.settings.general.config_paths.data_dir}/plugins/notification-email
> +          cp -f ${cfg.package}/libexec/crowdsec/plugins/notification-file ${cfg.settings.general.config_paths.data_dir}/plugins/notification-file
> +          cp -f ${cfg.package}/libexec/crowdsec/plugins/notification-http ${cfg.settings.general.config_paths.data_dir}/plugins/notification-http
> +          cp -f ${cfg.package}/libexec/crowdsec/plugins/notification-sentinel ${cfg.settings.general.config_paths.data_dir}/plugins/notification-sentinel
> +          cp -f ${cfg.package}/libexec/crowdsec/plugins/notification-slack ${cfg.settings.general.config_paths.data_dir}/plugins/notification-slack
> +          cp -f ${cfg.package}/libexec/crowdsec/plugins/notification-splunk ${cfg.settings.general.config_paths.data_dir}/plugins/notification-splunk

oh wait @gaelj could it be that we are missing this PR here? https://github.com/NixOS/nixpkgs/pull/445639
