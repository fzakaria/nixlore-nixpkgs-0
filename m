From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: add systemd unit tests
Date: Sun, 26 Apr 2026 16:30:00 +0000
Message-ID: <512912.rc3143787082@nixpkgs.nixlore.dev>
In-Reply-To: <512912.rc3140406377@nixpkgs.nixlore.dev>
References: <512912@nixpkgs.nixlore.dev> <512912.rc3140406377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512912#discussion_r3143787082
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ceph-single-node-systemd.nix b/nixos/tests/ceph-single-node-systemd.nix
> @@ -0,0 +1,306 @@
> [...]
> +        };
> +        "/var/lib/ceph/osd".d = {
> +          user = "ceph";
> +          group = "ceph";
> +        };
> +      };
> +
> +      # Enable ceph untis on boot. systemd.packages can't handle this automatically

That one was mostly meant as a reference to the actual source code.
I don't think we need to ship that file, just saying "hey, there's a full list of all the units which upstream ceph has/supports over in their repo" would be enough.
