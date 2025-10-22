From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seagoat: disable broken tests under click 8.2.0
Date: Wed, 22 Oct 2025 03:09:15 +0000
Message-ID: <454297.rc2450294038@nixpkgs.nixlore.dev>
In-Reply-To: <454297.patch.b3bf77336437@nixpkgs.nixlore.dev>
References: <454297@nixpkgs.nixlore.dev> <454297.patch.b3bf77336437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454297#discussion_r2450294038
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seagoat/failing_tests.nix b/pkgs/by-name/se/seagoat/failing_tests.nix
> @@ -51,4 +51,14 @@
>    "test_file_change_many_times_is_first_result"
>    "test_newer_change_can_beat_frequent_change_in_past"
>    "test_commit_messages_with_three_or_more_colons"
> +
> +  # Compatibility issue with pytest-asyncio 1.1.0

```suggestion
  # Compatibility issue with click 3.2
```
