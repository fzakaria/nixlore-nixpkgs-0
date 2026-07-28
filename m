From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/feishin: init module
Date: Tue, 28 Jul 2026 07:41:23 +0000
Message-ID: <545362.rc3663684720@nixpkgs.nixlore.dev>
In-Reply-To: <545362.patch.fca2615fa3df@nixpkgs.nixlore.dev>
References: <545362@nixpkgs.nixlore.dev> <545362.patch.fca2615fa3df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545362#discussion_r3663684720
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -36,6 +36,8 @@
>  
>  - [mail-tlsa-check-exporter](https://github.com/ietf-tools/mail-tlsa-check-exporter), validates SMTP / IMAP server certificates against a TLSA record as a Prometheus exporter. Available as [services.prometheus.exporters.mail-tlsa-check](#opt-services.prometheus.exporters.mail-tlsa-check.enable).
>  
> +- [feishin](https://github.com/jeffvli/feishin), a modern self-hosted music player

```suggestion
- [feishin](https://github.com/jeffvli/feishin), a modern self-hosted music player. Available as [services.feishin](#opt-services.feishin.enable).
```
Something like this, it should be obvious that its the web service not the desktop client
