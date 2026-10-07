From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mitmdump: init module
Date: Wed, 07 Oct 2026 12:21:20 +0000
Message-ID: <430912.rc4206792030@nixpkgs.nixlore.dev>
In-Reply-To: <430912.patch.d1a85fa112f9@nixpkgs.nixlore.dev>
References: <430912@nixpkgs.nixlore.dev> <430912.patch.d1a85fa112f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430912#discussion_r4206792030
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mitmdump/manual.md b/nixos/modules/services/networking/mitmdump/manual.md
> @@ -0,0 +1,200 @@
> [...]
> +## Getting Started {#module-services-mitmdump-getting-started}
> +
> +Let's assume a server is listening on port 8000
> +which responds a plain text response `test1`
> +and its related systemd service is named `test1.service`.
> +Sorry, creative naming is not my forte.
> +
> +Let's put an mitmdump instance in front of it, like so:

```suggestion
To put mitmdump instance in front of it:
```

Same as above no `let's`  but not sure if 'put' is the right verb here.
