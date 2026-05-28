From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs-lib/formats: reimplement toml.generate with Rust
Date: Thu, 28 May 2026 16:09:10 +0000
Message-ID: <513796.rc3319139190@nixpkgs.nixlore.dev>
In-Reply-To: <513796.rc3316192351@nixpkgs.nixlore.dev>
References: <513796@nixpkgs.nixlore.dev> <513796.rc3316192351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513796#discussion_r3319139190
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/json2x/Cargo.toml b/pkgs/pkgs-lib/formats/json2x/Cargo.toml
> @@ -0,0 +1,23 @@
> [...]
> +
> +[dependencies]
> +anyhow = "1.0.102"
> +serde_json = "1.0.149"
> +
> +[dependencies.clap]
> +version = "4.6.1"
> +features = ["derive", "unicode"]

thanks for the suggestion, the trade offs should be worth it assuming that unicode characters in file names still work, pushed a commit to make the switch
