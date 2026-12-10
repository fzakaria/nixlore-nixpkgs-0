From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: rename from nixos-rebuild-ng
Date: Thu, 10 Dec 2026 19:22:12 +0000
Message-ID: <599922.rc4877875163@nixpkgs.nixlore.dev>
In-Reply-To: <599922.rc4871685236@nixpkgs.nixlore.dev>
References: <599922@nixpkgs.nixlore.dev> <599922.rc4871685236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599922#discussion_r4877875163
X-GitHub-Login: dotlambda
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

I replaced nixos-rebuild-ng with nixos-rebuild treewide, didn't actually look at each instance.
