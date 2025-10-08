From: "cedev-1" <cedev-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sshm: init at 1.8.0
Date: Wed, 08 Oct 2025 18:31:57 +0000
Message-ID: <449990.rc2414700513@nixpkgs.nixlore.dev>
In-Reply-To: <449990.rc2414661381@nixpkgs.nixlore.dev>
References: <449990@nixpkgs.nixlore.dev> <449990.rc2414661381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449990#discussion_r2414700513
X-GitHub-Login: cedev-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sshm/package.nix b/pkgs/by-name/ss/sshm/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  vendorHash = "sha256-aU/+bxcETs/Jq5FVAdiioyuc1AufvWeiqFQ7uo1cK1k=";
> +
> +  subPackages = [ "." ];
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];

Yes, with `"-X=github.com/Gu1llaum-3/sshm/cmd.AppVersion=${version}"`, 
it returns `sshm version 1.8.0` as expected.
