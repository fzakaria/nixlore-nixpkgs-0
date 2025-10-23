From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Thu, 23 Oct 2025 19:47:34 +0000
Message-ID: <440052.rc2457011576@nixpkgs.nixlore.dev>
In-Reply-To: <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2457011576
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/concourse.nix b/nixos/tests/concourse.nix
> @@ -0,0 +1,324 @@
> [...]
> +            };
> +            environment = {
> +              #CONCOURSE_BIND_IP = "127.0.0.1";
> +              #CONCOURSE_BIND_PORT = "9001";
> +              #CONCOURSE_GARDEN_EXTERNAL_IP = ip.worker;
> +              CONCOURSE_CONTAINERD_EXTERNAL_IP = ip.worker;
> +              #CONCOURSE_CONTAINERD_DNS_PROXY_ENABLE = "true";
> +              #CONCOURSE_CONTAINERD_ALLOW_HOST_ACCESS = "true";

```suggestion
              CONCOURSE_CONTAINERD_EXTERNAL_IP = ip.worker;
```
