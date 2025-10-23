From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iio-niri: init at 1.2.1
Date: Thu, 23 Oct 2025 08:41:54 +0000
Message-ID: <454551.r3368839571@nixpkgs.nixlore.dev>
In-Reply-To: <454551@nixpkgs.nixlore.dev>
References: <454551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454551#pullrequestreview-3368839571
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built a machine with 

```nix
nix-repl> :b (lib.nixosSystem { system = "x86_64-linux"; modules = [{ boot.isContainer = true; services.iio-niri.enable = true; }]; }).config.system.build.toplevel
```

And inspected the system units, looks good :+1:

Reviewed-by: h7x4 <h7x4@users.noreply.github.com>
