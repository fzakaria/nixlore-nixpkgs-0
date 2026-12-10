From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: rename from nixos-rebuild-ng
Date: Thu, 10 Dec 2026 11:39:24 +0000
Message-ID: <599922.rc4871685236@nixpkgs.nixlore.dev>
In-Reply-To: <599922.patch.57b521348575@nixpkgs.nixlore.dev>
References: <599922@nixpkgs.nixlore.dev> <599922.patch.57b521348575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599922#discussion_r4871685236
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild/src/tests/test_services.py b/pkgs/by-name/ni/nixos-rebuild/src/tests/test_services.py
> @@ -159,8 +159,8 @@ def test_reexec(
>  ) -> None:
>      mock_run.return_value = CompletedProcess([], 0, stdout="")
>  
> -    monkeypatch.setattr(s, "EXECUTABLE", "nixos-rebuild-ng")
> -    argv = ["/path/bin/nixos-rebuild-ng", "switch", "--no-flake"]
> +    monkeypatch.setattr(s, "EXECUTABLE", "nixos-rebuild")

I am almost sure that this is unnecessary, but I will take a look on these later.
