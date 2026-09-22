From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Tue, 22 Sep 2026 11:02:54 +0000
Message-ID: <505237.rc4070899852@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.a89116e60d9f@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.a89116e60d9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4070899852
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-gui/package.nix b/pkgs/by-name/gz/gz-gui/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +    hash = "sha256-s34FtTFWV6+qakYz6atZfl20y7u8KQAU58a63FghhKc=";
> +  };
> +
> +  patches = [
> +    # Fix test race: TopicEcho_TEST and Publisher_TEST both used the /echo topic;
> +    # use a unique topic name in TopicEcho_TEST to avoid cross-contamination
> +    # under parallel ctest execution.
> +    # TODO: Remove after update to > 10.0.0

What's different after 10.0.0?
