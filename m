From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-pray: init at 0.1.13
Date: Tue, 14 Oct 2025 13:15:34 +0000
Message-ID: <451927.rc2429133685@nixpkgs.nixlore.dev>
In-Reply-To: <451927.rc2428914028@nixpkgs.nixlore.dev>
References: <451927@nixpkgs.nixlore.dev> <451927.rc2428914028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451927#discussion_r2429133685
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-pray/package.nix b/pkgs/by-name/go/go-pray/package.nix

I'd recommend using simplified version and a fixed timestamp `1970-01-01T00:00:00Z` for better maintainability.

For ref:

https://github.com/NixOS/nixpkgs/blob/fe460b7778013485ef6edb05d4097cdb7b339a6c/pkgs/by-name/zs/zs/package.nix#L25-L27

https://github.com/NixOS/nixpkgs/blob/8204ce98a9fb4aae05adb633b6ba448ab53326ac/pkgs/tools/networking/ivpn/default.nix#L43-L44
