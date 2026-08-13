From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/userborn: import legacy /var/lib/nixos state on first run
Date: Thu, 13 Aug 2026 10:13:16 +0000
Message-ID: <510342.rc3774404744@nixpkgs.nixlore.dev>
In-Reply-To: <510342.rc3697047852@nixpkgs.nixlore.dev>
References: <510342@nixpkgs.nixlore.dev> <510342.rc3697047852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510342#discussion_r3774404744
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/userborn-import-legacy/src/main.rs b/pkgs/by-name/us/userborn-import-legacy/src/main.rs
> @@ -0,0 +1,346 @@
> [...]
> +        }
> +    }
> +    for line in lines {
> +        f.write_all(line.as_bytes())?;
> +        f.write_all(b"\n")?;
> +    }
> +    Ok(())
> +}

Yeah, good point, I did that now.
