From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lasuite-docs: 5.7.0 -> 6.0.4
Date: Tue, 03 Nov 2026 18:00:19 +0000
Message-ID: <572618.rc4458551966@nixpkgs.nixlore.dev>
In-Reply-To: <572618.patch.14380f643036@nixpkgs.nixlore.dev>
References: <572618@nixpkgs.nixlore.dev> <572618.patch.14380f643036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572618#discussion_r4458551966
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -277,6 +277,11 @@
>    `[ "extensions::bearertokenauth::token=stub" ]`, or set
>    `services.opentelemetry-collector.validateConfigFile = false` to opt out.
>  
> +- LaSuite Docs has been upgraded to 6.x. The collaboration server has been replaced
> +  by a new component. Before rolling out the update, read the guide on how to
> +  [migrate the data](https://github.com/suitenumerique/docs/blob/v6.0.0/UPGRADE.md)
> +  and the [options' docs in the NixOS manual](options.html#opt-services.lasuite-docs.yhub.settings).

Nit: You can drop the `options.html` here:

```suggestion
  and the [options' docs in the NixOS manual](#opt-services.lasuite-docs.yhub.settings).
```
