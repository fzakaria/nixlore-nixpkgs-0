From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinnacle: init at 0.2.4
Date: Sat, 04 Jul 2026 02:28:01 +0000
Message-ID: <482695.rc3522417227@nixpkgs.nixlore.dev>
In-Reply-To: <482695.patch.194ffa5b776f@nixpkgs.nixlore.dev>
References: <482695@nixpkgs.nixlore.dev> <482695.patch.194ffa5b776f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482695#discussion_r3522417227
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4608,6 +4608,13 @@
> [...]
>      name = "Casey Avila";
>    };
> +  cassandracomar = {
> +    name = "Cassandra Comar";
> +    github = "cassandracomar";
> +    githubId = 320772;
> +    email = "cass@mountclare.net";
> +    keys = [ { fingerprint = "104E E74E 24A0 372B EAF5  5533 B019 18F7 7E04 AC99"; } ];

issue (blocking): sign maintainer commit with listed key or remove `keys`

https://github.com/NixOS/nixpkgs/blob/17abb5854fabe4a482225376d817e5043ec2b32b/maintainers/README.md?plain=1#L78-L85  requires entries with `keys` to be added by a commit signed by that key. `git show --show-signature 6dc9935` shows no signature, so either recommit signed with `104E E74E 24A0 372B EAF5 5533 B019 18F7 7E04 AC99` or drop the `keys` field.
