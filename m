From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinnacle: init at 0.2.4
Date: Thu, 09 Apr 2026 04:53:09 +0000
Message-ID: <482695.rc3055532110@nixpkgs.nixlore.dev>
In-Reply-To: <482695.patch.194ffa5b776f@nixpkgs.nixlore.dev>
References: <482695@nixpkgs.nixlore.dev> <482695.patch.194ffa5b776f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482695#discussion_r3055532110
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4433,6 +4435,13 @@
> [...]
>    };
> +  cassandracomar = {
> +    name = "Cassandra Comar";
> +    github = "cassandracomar";
> +    githubId = 320772;
> +    email = "cass@mountclare.net";
> +    keys = [ { fingerprint = "104E E74E 24A0 372B EAF5  5533 B019 18F7 7E04 AC99"; } ];
> +  };

separate first commit, please. we want it separate from the addition of package and modules.
