From: "maximumstock" <maximumstock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add hoymiles-wifi & ha-hoymiles-wifi packages
Date: Sat, 02 May 2026 06:36:19 +0000
Message-ID: <474630.rc3176259448@nixpkgs.nixlore.dev>
In-Reply-To: <474630.rc3175653601@nixpkgs.nixlore.dev>
References: <474630@nixpkgs.nixlore.dev> <474630.rc3175653601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474630#discussion_r3176259448
X-GitHub-Login: maximumstock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/hoymiles_wifi/package.nix b/pkgs/servers/home-assistant/custom-components/hoymiles_wifi/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    owner = "suaveolent";
> +    repo = "ha-hoymiles-wifi";
> +    tag = "v${version}";
> +    hash = "sha256-6NxsnRAo8KjlKYfyqosdS0Q34j0KBNNRUWbZmQOvxJk=";
> +  };
> +
> +  dependencies = [ hoymiles-wifi ];
> +

Thank you very much for checking in, I'll resolve these later today.
